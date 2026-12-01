import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/widgets/app_elevated_button.dart';
import 'package:evently/features/on_boarding_view/presenter/widgets/custom_switch_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class WelcomeScreen extends StatefulWidget {
  new({super.key});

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
                "Personalize Your Experience",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                "Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.",
                style: Theme.of(context).textTheme.bodyLarge
                    ?.copyWith(letterSpacing: 0),
              ),
              Row(
                children: [
                  Text(
                    "Language",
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
                      "English",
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
                      "Arabic",
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(color: AppColors.lightMain),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text("Theme", style: Theme.of(context).textTheme.titleMedium),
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
              AppElevatedButton(title: "Let’s start", onTap: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
