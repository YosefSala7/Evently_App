import 'package:evently/core/data/models/auth_request.dart';
import 'package:evently/core/firebase_utils/farebase_auth_services.dart';
import 'package:evently/core/firebase_utils/firebase_google_auth.dart';
import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/services/toast_services.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/utils/extentions.dart';
import 'package:evently/core/widgets/app_elevated_button.dart';
import 'package:evently/core/widgets/app_text_field.dart';
import 'package:evently/features/auth/widgets/google_app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';

class SignInView extends StatelessWidget {
  SignInView({super.key});
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final settingProvider = Provider.of<SettingsProvider>(
      context,
      listen: false,
    );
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
                      isDarkMode: settingProvider.isDarkMode(),
                      color: AppColors.darkMain,
                    ),
                Form(
                  key: _formKey,
                  child: Column(
                    spacing: 16,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.login_to_account,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      CustomTextField(
                        controller: emailController,
                        hintText: 'Enter your email',
                        prefixIcon: Assets.icons.sms.image(width: 24),
                        validator: (value) {
                          final emailRegExp = RegExp(
                            r"^[\w]{2,}\@[a-z]{2,}\.[a-z]{2,}",
                          );
                          String data = value?.trim() ?? "";
                          if (data.isEmpty) {
                            return "required field";
                          }
                          if (!emailRegExp.hasMatch(data)) {
                            return "Enter a valid email";
                          }
                          return null;
                        },
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        spacing: 8,
                        children: [
                          CustomTextField(
                            controller: passwordController,
                            hintText: 'Enter your password',
                            prefixIcon: Assets.icons.lock.image(width: 24),
                            isObscure: true,
                            isPassword: true,
                            validator: (value) {
                              String data = value?.trim() ?? "";
                              if (data.isEmpty) {
                                return "required field";
                              }

                              return null;
                            },
                          ),
                          Bounceable(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.forgetPassRoute,
                              );
                            },
                            child: Text(
                              "Forget Password?",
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
                        ],
                      ),
                    ],
                  ),
                ),
                AppElevatedButton(
                  onTap: () async {
                    if (_formKey.currentState!.validate()) {
                      EasyLoading.show();
                      await FarebaseAuthServices.signIn(
                        SignInRequest(
                          email: emailController.text,
                          password: passwordController.text,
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
                  title: 'Login',
                ),
                Column(
                  spacing: 24,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: "Don't have an account? ",
                        style: Theme.of(context).textTheme.bodyMedium,
                        children: [
                          WidgetSpan(
                            child: Bounceable(
                              onTap: () {
                                Navigator.pushNamed(
                                  context,
                                  AppRoutes.signUpRoute,
                                );
                              },
                              child: Text(
                                'Sign Up',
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
                            'Or',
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
                      onTap: () async {
                        EasyLoading.show();
                        await FirebaseGoogleAuth.signIn().then(
                        (value) {
                          if(value){
                            EasyLoading.dismiss();
                            SnackBarSevices.showSuccessMeassage("Logged In Succefully");
                            Navigator.pushReplacementNamed(context, AppRoutes.layoutRoute);
                          }else{
                            EasyLoading.dismiss();
                            SnackBarSevices.showErrorMeassage("field to login");
                          }
                        });
                      },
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
