import 'package:cached_network_image/cached_network_image.dart';
import 'package:evently/core/firebase_utils/farebase_auth_services.dart';
import 'package:evently/core/firebase_utils/firebase_google_auth.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/services/toast_services.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/theme/app_theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    final isDark = settingsProvider.isDarkMode();
    final user = FirebaseAuth.instance.currentUser;

    final email = user?.email ?? '';
    final name = user?.displayName ?? AppLocalizations.of(context)!.user;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 25),

            // Profile Header
            Column(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  clipBehavior: Clip.hardEdge,
                  alignment: Alignment.center,
                  child: CachedNetworkImage(
                    imageUrl: user?.photoURL ?? "",
                    imageBuilder: (context, imageProvider) => Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    placeholder: (context, url) => Container(
                      color: Colors.grey.shade300,
                      alignment: Alignment.center,
                      child: const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      width: 100,
                      height: 100,
                      color: Colors.grey.shade300,
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.person,
                        size: 48,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                Text(
                  name,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.mainText(context),
                    fontWeight: .w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  email,
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: AppColors.secText(context)),
                ),
              ],
            ),

            const SizedBox(height: 32),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  // Dark Mode
                  Material(
                    color: AppColors.inputs(context),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      height: 56,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.stroke(context)),
                      ),
                      child: Row(
                        children: [
                          Text(
                            AppLocalizations.of(context)!.dark_mode,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(color: AppColors.mainText(context)),
                          ),
                          const Spacer(),
                          Switch(
                            value: isDark,
                            onChanged: (value) {
                              isDark
                                  ? settingsProvider.setTheme(
                                      AppTheme.lightTheme,
                                    )
                                  : settingsProvider.setTheme(
                                      AppTheme.darkTheme,
                                    );
                            },
                            activeThumbColor: AppColors.main(context),
                            activeTrackColor: AppColors.main(context)
                                .withValues(alpha: 0.3),
                            inactiveThumbColor: AppColors.white,
                            inactiveTrackColor: AppColors.disable,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: AppColors.inputs(context),
                    ),
                    child: Bounceable(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          backgroundColor: AppColors.inputs(context),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(24),
                            ),
                          ),
                          builder: (bottomSheetContext) {
                            return SafeArea(
                              child: Padding(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  spacing: 8,
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!.choose_language,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge
                                          ?.copyWith(
                                            color: AppColors.mainText(context),
                                            fontWeight: .w600,
                                          ),
                                    ),

                                    const SizedBox(height: 16),

                                    Container(
                                      width: .infinity,
                                      padding: EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color:
                                            settingsProvider.languageCode ==
                                                'en'
                                            ? AppColors.main(context)
                                                  .withValues(alpha: 0.3)
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Bounceable(
                                        onTap: () {
                                          Navigator.pop(bottomSheetContext);
                                          settingsProvider.setLanguage('en');
                                        },
                                        child: Text(
                                          AppLocalizations.of(context)!.english,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(
                                                color:
                                                    settingsProvider
                                                            .languageCode ==
                                                        'en'
                                                    ? AppColors.main(context)
                                                    : AppColors.mainText(
                                                        context,
                                                      ),
                                              ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      width: .infinity,
                                      padding: EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color:
                                            settingsProvider.languageCode ==
                                                'ar'
                                            ? AppColors.main(context)
                                                  .withValues(alpha: 0.3)
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Bounceable(
                                        onTap: () {
                                          Navigator.pop(bottomSheetContext);
                                          settingsProvider.setLanguage('ar');
                                        },
                                        child: Text(
                                          AppLocalizations.of(context)!.arabic,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(
                                                color:
                                                    settingsProvider
                                                            .languageCode ==
                                                        'ar'
                                                    ? AppColors.main(context)
                                                    : AppColors.mainText(
                                                        context,
                                                      ),
                                              ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        height: 56,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.stroke(context)),
                        ),
                        child: Row(
                          children: [
                            Text(
                              AppLocalizations.of(context)!.language,
                              style: Theme.of(context).textTheme.bodyLarge
                                  ?.copyWith(
                                    color: AppColors.mainText(context),
                                  ),
                            ),
                            const Spacer(),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: AppColors.main(context),
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  // Logout
                  Material(
                    color: AppColors.inputs(context),
                    borderRadius: BorderRadius.circular(16),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () async {
                        await FirebaseAuth.instance.signOut();

                        // Navigate to login screen here
                      },
                      child: Bounceable(
                        onTap: () async {
                          EasyLoading.show();
                          if (user?.providerData[0].providerId == "password") {
                            await FarebaseAuthServices.signOut().then((value) {
                              if (value) {
                                EasyLoading.dismiss();
                                SnackBarSevices.showSuccessMeassage(
                                  AppLocalizations.of(context)!.logout_success,
                                );
                              } else {
                                EasyLoading.dismiss();
                                SnackBarSevices.showErrorMeassage(
                                  AppLocalizations.of(context)!.logout_error,
                                );
                              }
                            });
                          } else if (user?.providerData[0].providerId ==
                              "google.com") {
                            await FirebaseGoogleAuth.signOut().then((value) {
                              if (value) {
                                EasyLoading.dismiss();
                                SnackBarSevices.showSuccessMeassage(
                                  AppLocalizations.of(context)!.logout_success,
                                );
                              } else {
                                EasyLoading.dismiss();
                                SnackBarSevices.showErrorMeassage(
                                  AppLocalizations.of(context)!.logout_error,
                                );
                              }
                            });
                          }
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            AppRoutes.signInRoute,
                            (route) => false,
                          );
                        },
                        child: Container(
                          height: 56,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.stroke(context),
                            ),
                          ),
                          child: Row(
                            children: [
                              Text(
                                AppLocalizations.of(context)!.logout,
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(
                                      color: AppColors.mainText(context),
                                    ),
                              ),
                              const Spacer(),
                              const Icon(
                                Icons.logout,
                                color: AppColors.red,
                                size: 22,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
