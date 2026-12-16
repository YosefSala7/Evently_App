import 'package:evently/core/data/models/auth_request.dart';
import 'package:evently/core/firebase_utils/farebase_auth_services.dart';
import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/utils/extentions.dart';
import 'package:evently/core/widgets/app_elevated_button.dart';
import 'package:evently/core/widgets/app_text_field.dart';
import 'package:evently/features/auth/widgets/google_app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';

class SignUpView extends StatelessWidget {
  new({super.key});
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final settignProvider = Provider.of<SettingsProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              spacing: 48,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Assets.images.evently
                    .image(width: MediaQuery.widthOf(context) * 0.4)
                    .darkModeWidget(
                      isDarkMode: settignProvider.isDarkMode(),
                      color: AppColors.darkMain,
                    ),
                Form(
                  key: _formKey,
                  child: Column(
                    spacing: 16,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.create_account,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      CustomTextField(
                        controller: _nameController,
                        validator: (value) {
                          String data = value?.trim() ?? "";
                          if (data.isEmpty) {
                            return AppLocalizations.of(context)!.required_field;
                          }
                        },
                        hintText: AppLocalizations.of(context)!.enter_name,
                        prefixIcon: Assets.icons.sms.image(width: 24),
                      ),
                      CustomTextField(
                        controller: _emailController,
                        hintText: AppLocalizations.of(context)!.enter_email,
                        prefixIcon: Assets.icons.sms.image(width: 24),
                        validator: (value) {
                          final emailRegExp = RegExp(
                            r"^[\w]{2,}\@[a-z]{2,}\.[a-z]{2,}",
                          );
                          String data = value?.trim() ?? "";
                          if (data.isEmpty) {
                            return AppLocalizations.of(context)!.required_field;
                          }
                          if (!emailRegExp.hasMatch(data)) {
                            return AppLocalizations.of(context)!.enter_valid_email;
                          }
                          return null;
                        },
                      ),
                      CustomTextField(
                        controller: _passwordController,
                        hintText: AppLocalizations.of(context)!.enter_password,
                        prefixIcon: Assets.icons.lock.image(width: 24),
                        isObscure: true,
                        isPassword: true,
                        validator: (value) {
                          final passwordRegExp = RegExp(r"\d\w\W");
                          String data = value?.trim() ?? "";
                          if (data.isEmpty) {
                            return AppLocalizations.of(context)!.required_field;
                          }
                          if (!passwordRegExp.hasMatch(data)) {
                            return AppLocalizations.of(context)!.weak_password;
                          }
                          return null;
                        },
                      ),
                      CustomTextField(
                        controller: _confirmPasswordController,
                        hintText: AppLocalizations.of(context)!.confirm_password,
                        prefixIcon: Assets.icons.lock.image(width: 24),
                        isObscure: true,
                        isPassword: true,
                        validator: (value) {
                          String data = value?.trim() ?? "";
                          if (data.isEmpty) {
                            return AppLocalizations.of(context)!.required_field;
                          }
                          if (data != _passwordController.text) {
                            return AppLocalizations.of(context)!.password_mismatch;
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
                AppElevatedButton(
                  onTap: () async {
                    if (_formKey.currentState!.validate()) {
                      EasyLoading.show();
                      await FarebaseAuthServices.signUp(
                        SignUpRequest(
                          name: _nameController.text,
                          email: _emailController.text,
                          password: _passwordController.text,
                        ),
                      ).then((value) {
                        if (value) {
                          EasyLoading.dismiss();
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.layoutRoute,
                          );
                        } else {
                          EasyLoading.dismiss();
                        }
                      });
                    }
                  },
                  title: AppLocalizations.of(context)!.sign_up,
                ),
                Column(
                  spacing: 24,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: AppLocalizations.of(context)!.already_have_account,
                        style: Theme.of(context).textTheme.bodyMedium,
                        children: [
                          WidgetSpan(
                            child: Bounceable(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.signInRoute,
                                );
                              },
                              child: Text(
                                AppLocalizations.of(context)!.login,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: AppColors.main(context),
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColors.main(context),
                                      decorationThickness: 1.5,
                                    ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: AppColors.main(context),
                            thickness: 1,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            AppLocalizations.of(context)!.or,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppColors.main(context)),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: AppColors.main(context),
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),
                    GoogleAppButton(
                      onTap: () {},
                      title: AppLocalizations.of(context)!.sign_up_with_google,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
