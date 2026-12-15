import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/theme/app_theme.dart';
import 'package:evently/core/utils/extentions.dart';
import 'package:evently/core/widgets/app_elevated_button.dart';
import 'package:evently/features/on_boarding_view/presenter/widgets/custom_switch_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            spacing: 20,
            crossAxisAlignment: .start,
            children: [
              Align(
                alignment: .center,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Assets.images.evently
                      .image(width: MediaQuery.widthOf(context) * 0.4)
                      .darkModeWidget(isDarkMode: settingsProvider.isDarkMode(), color: AppColors.darkMain),
                ),
              ),
              Assets.images.beingCreative.image().darkModeWidget(
                isDarkMode: settingsProvider.isDarkMode(),color: AppColors.darkMain
              ),
              Text(
                AppLocalizations.of(context)!.welcomeHeader,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(
                height: MediaQuery.heightOf(context) * 0.085,
                child: Text(
                  AppLocalizations.of(context)!.welcomeDesc,
                  style: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(letterSpacing: 0),
                ),
              ),
              Row(
                children: [
                  Text(
                    AppLocalizations.of(context)!.language,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Spacer(),
                  CustomSwitchButton(
                    onTap: () {
                      settingsProvider.setLanguage('en');
                    },
                    isSelected: settingsProvider.languageCode == 'en',
                    text: AppLocalizations.of(context)!.english,
                  ),
                  Gap(5),
                  CustomSwitchButton(
                    onTap: () {
                      settingsProvider.setLanguage('ar');
                    },
                    isSelected: settingsProvider.languageCode == 'ar',
                    text: AppLocalizations.of(context)!.arabic,
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    AppLocalizations.of(context)!.theme,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Spacer(),
                  CustomSwitchButton(
                    onTap: () {
                      settingsProvider.setTheme(AppTheme.lightTheme);
                    },
                    isSelected:
                        settingsProvider.themeMode == AppTheme.lightTheme,
                    icon: Assets.icons.sun.image(),
                  ),
                  Gap(5),
                  CustomSwitchButton(
                    onTap: () {
                      settingsProvider.setTheme(AppTheme.darkTheme);
                    },
                    isSelected:
                        settingsProvider.themeMode == AppTheme.darkTheme,
                    icon: Assets.icons.moon.image(),
                  ),
                ],
              ),
              AppElevatedButton(
                title: AppLocalizations.of(context)!.letsStart,
                onTap: () {
                  Navigator.pushReplacementNamed(
                      context, AppRoutes.onBoardingRoute);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
