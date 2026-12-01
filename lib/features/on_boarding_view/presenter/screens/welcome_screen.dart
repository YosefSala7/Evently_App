import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/widgets/app_elevated_button.dart';
import 'package:evently/features/on_boarding_view/presenter/widgets/custom_switch_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  bool isEnglish = true;
  bool isLightTheme = true;

  @override
  Widget build(BuildContext context) {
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
                  child: Assets.images.evently.image(
                    width: MediaQuery.widthOf(context) * 0.4,
                  ),
                ),
              ),
              Assets.images.beingCreative.image(),
              Text(
                AppLocalizations.of(context)!.welcomeHeader,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                AppLocalizations.of(context)!.welcomeDesc,
                style: Theme.of(context).textTheme.bodyLarge
                    ?.copyWith(letterSpacing: 0),
              ),
              Row(
                children: [
                  Text(
                    AppLocalizations.of(context)!.language,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Spacer(),
                  CustomSwitchButton(
                    onTap: (){
                      setState(() {
                        isEnglish = true;
                      });
                    },
                    isSelected: isEnglish,
                    child: Text(
                      AppLocalizations.of(context)!.english,
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(color: AppColors.white),
                    ),
                  ),
                  Gap(5),
                  CustomSwitchButton(
                    onTap: () {
                      setState(() {
                        isEnglish=false;
                      });
                    },
                    isSelected: !isEnglish,
                    child: Text(
                      AppLocalizations.of(context)!.arabic,
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(color: AppColors.lightMain),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(AppLocalizations.of(context)!.theme, style: Theme.of(context).textTheme.titleMedium),
                  Spacer(),
                  CustomSwitchButton(
                    onTap: () {
                      setState(() {
                        isLightTheme = true;
                      });
                    },
                    isSelected: isLightTheme,
                    child: Assets.icons.sun.image(),
                  ),
                  Gap(5),
                  CustomSwitchButton(
                    onTap: () {
                      setState(() {
                        isLightTheme = false;
                      });
                    },
                    isSelected: !isLightTheme,
                    child: Assets.icons.moon.image(),
                  ),
                ],
              ),
              AppElevatedButton(title: AppLocalizations.of(context)!.letsStart, onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
