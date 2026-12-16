import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/utils/extentions.dart';
import 'package:evently/core/utils/shared_prefs_storage.dart';
import 'package:evently/core/widgets/app_arrow_back.dart';
import 'package:evently/core/widgets/app_elevated_button.dart';
import 'package:evently/features/onboarding/data/models/on_boarding_modal.dart';
import 'package:evently/features/onboarding/presenter/widgets/custom_indicator.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:provider/provider.dart';





  //انا اللي كلمتك و عملت الابلكيشن كله

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});
  static const String routeName = '/onBoarding';

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  int selectedIndex = 0;
  late PageController pageController;
  @override
  initState() {
    super.initState();
    pageController = PageController(initialPage: selectedIndex);
  }

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    List<OnBoardingModal> onBoardingList = [
      OnBoardingModal(
        img: Assets.images.onBoarding.onBoarding1.image(),
        title: AppLocalizations.of(context)!.onBoarding1Header,
        description: AppLocalizations.of(context)!.onBoarding1Desc,
      ),
      OnBoardingModal(
        img: Assets.images.onBoarding.onBoarding2.image(),
        title: AppLocalizations.of(context)!.onBoarding2Header,
        description: AppLocalizations.of(context)!.onBoarding2Desc,
      ),
      OnBoardingModal(
        img: Assets.images.onBoarding.onBoarding3.image(),
        title: AppLocalizations.of(context)!.onBoarding3Header,
        description: AppLocalizations.of(context)!.onBoarding3Desc,
      ),
    ];
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            spacing: 15,
            children: [
              Directionality(
                textDirection: .ltr,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    selectedIndex != 0
                        ? AppArrowBack(
                            onTap: () {
                              pageController.previousPage(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                          )
                        : const SizedBox(width: 65),
                    Assets.images.evently
                        .image(width: MediaQuery.widthOf(context) * 0.4)
                        .darkModeWidget(isDarkMode: settingsProvider.isDarkMode(), color: AppColors.darkMain),
                    Bounceable(
                      onTap: () {
                        SharedPrefsStorage.saveBool('isFirstTime', false);
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.signInRoute,
                        );
                      },
                      child: Container(
                        width: 65,
                        height: 35,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.inputs(context),
                          border: Border.all(color: AppColors.stroke(context)),
                        ),
                        child: Center(
                          child: Text(
                            AppLocalizations.of(context)!.skip,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.main(context),
                                ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Stack(
                  alignment: .center,
                  children: [
                    Column(
                      children: [
                        Expanded(
                          child: PageView.builder(
                            onPageChanged: (index) {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            controller: pageController,
                            itemCount: onBoardingList.length,
                            itemBuilder: (context, index) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: 12,
                                children: [
                                  onBoardingList[index].img.darkModeWidget(
                                    isDarkMode: settingsProvider.isDarkMode(),color: AppColors.darkMain
                                  ),
                                  Spacer(),
                                  Text(
                                    onBoardingList[index].title,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                  Text(
                                    onBoardingList[index].description,
                                    style: Theme.of(context).textTheme.bodyLarge
                                        ?.copyWith(
                                          fontWeight: FontWeight.w400,
                                          letterSpacing: 0.4,
                                          height: 1.4,
                                        ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      top: MediaQuery.heightOf(context) * 0.43,
                      child: CustomIndicator(selectedIndex: selectedIndex),
                    ),
                  ],
                ),
              ),
              AppElevatedButton(
                title: selectedIndex == onBoardingList.length - 1
                    ? AppLocalizations.of(context)!.getStarted
                    : AppLocalizations.of(context)!.next,
                onTap: () {
                  selectedIndex == onBoardingList.length - 1
                      ? {
                          SharedPrefsStorage.saveBool('isFirstTime', false),
                          Navigator.pushReplacementNamed(
                            context,
                            AppRoutes.signInRoute,
                          ),
                        }
                      : pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
