import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/utils/extentions.dart';
import 'package:evently/core/widgets/app_elevated_button.dart';
import 'package:evently/core/widgets/app_text_field.dart';
import 'package:evently/features/auth/widgets/google_app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:provider/provider.dart';

class SignUpView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final settignProvider = Provider.of<SettingsProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 48,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Assets.images.evently
                  .image(width: MediaQuery.widthOf(context) * 0.4)
                  .darkModeWidget(isDarkMode: settignProvider.isDarkMode(),color: AppColors.darkMain),
              Column(
                spacing: 16,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Create your account',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  CustomTextField(
                    hintText: 'Enter your name',
                    prefixIcon: Assets.icons.sms.image(width: 24),
                  ),
                  CustomTextField(
                    hintText: 'Enter your email',
                    prefixIcon: Assets.icons.sms.image(width: 24),
                  ),
                  CustomTextField(
                    hintText: 'Enter your password',
                    prefixIcon: Assets.icons.lock.image(width: 24),
                    isObscure: true,
                    isPassword: true,
                  ),
                  CustomTextField(
                    hintText: 'Confirm your password',
                    prefixIcon: Assets.icons.lock.image(width: 24),
                    isObscure: true,
                    isPassword: true,
                  ),

                ],
              ),
              AppElevatedButton(onTap: () {}, title: 'Sign up'),
              Column(
                spacing: 24,
                children: [
                  RichText(
                    text: TextSpan(
                      text: "Already have an account? ",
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
                              'Login',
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
                  GoogleAppButton(onTap: () {}),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
