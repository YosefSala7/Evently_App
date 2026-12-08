import 'package:evently/core/data/models/category_model.dart';
import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/theme/app_theme.dart';
import 'package:evently/modules/home/presenter/widgets/tab_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:provider/provider.dart';

class HomeView extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int selectedCategoryIndex = 0;

  @override
  Widget build(BuildContext context) {
    List<CategoryModel> categories = [
      CategoryModel(
        iconImg: Assets.icons.allCategoryOutlined.image(width: 24, height: 24),
        title: AppLocalizations.of(context)?.all ?? "",
      ),
      CategoryModel(
        darkImg: Assets.images.categories.birthdayDark.image(),
        iconImg: Assets.icons.birthdayCategory.image(width: 24, height: 24),
        lightImg: Assets.images.categories.birthdayLight.image(),
        title: AppLocalizations.of(context)?.birthday ?? "",
      ),
      CategoryModel(
        darkImg: Assets.images.categories.bookClubDark.image(),
        iconImg: Assets.icons.bookClubCategory.image(width: 24, height: 24),
        lightImg: Assets.images.categories.bookClubLight.image(),
        title: AppLocalizations.of(context)?.book_club ?? "",
      ),
      CategoryModel(
        darkImg: Assets.images.categories.exhibitionDark.image(),
        iconImg: Assets.icons.exhibition.image(width: 24, height: 24),
        lightImg: Assets.images.categories.exhibitionLight.image(),
        title: AppLocalizations.of(context)?.exhibition ?? "",
      ),
      CategoryModel(
        darkImg: Assets.images.categories.meetingDark.image(),
        iconImg: Assets.icons.meeting.image(width: 24, height: 24),
        lightImg: Assets.images.categories.meetingLight.image(),
        title: AppLocalizations.of(context)?.meeting ?? "",
      ),
      CategoryModel(
        darkImg: Assets.images.categories.sportDark.image(),
        iconImg: Assets.icons.sportsCategory.image(width: 24, height: 24),
        lightImg: Assets.images.categories.sportLight.image(),
        title: AppLocalizations.of(context)?.sports ?? "",
      ),
    ];

    final settingsProvider = Provider.of<SettingsProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 24,
              ),
              child: Row(
                children: [
                  Column(
                    spacing: 4,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)?.welcome_back ?? "",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: .w400,
                          color: AppColors.secText(context),
                        ),
                      ),
                      Text(
                        "Youssef Salah",
                        style: Theme.of(context).textTheme.titleLarge
                            ?.copyWith(fontWeight: .w500),
                      ),
                    ],
                  ),
                  Spacer(),
                  Bounceable(
                    onTap: () {
                      settingsProvider.isDarkMode()
                          ? settingsProvider.setTheme(AppTheme.lightTheme)
                          : settingsProvider.setTheme(AppTheme.darkTheme);
                    },
                    child: settingsProvider.isDarkMode()
                        ? Assets.icons.moon.image(
                            width: 24,
                            color: AppColors.main(context),
                          )
                        : Assets.icons.sun.image(
                            width: 24,
                            color: AppColors.main(context),
                          ),
                  ),
                  SizedBox(width: 8),
                  Bounceable(
                    onTap: () {
                      settingsProvider.languageCode == "en"
                          ? settingsProvider.setLanguage("ar")
                          : settingsProvider.setLanguage("en");
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5.5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.main(context),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        settingsProvider.languageCode == "en"
                            ? AppLocalizations.of(context)?.en ?? ""
                            : AppLocalizations.of(context)?.ar ?? "",
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: AppColors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            DefaultTabController(
              initialIndex: 0,
              length: categories.length,
              child: Column(
                children: [
                  TabBar(
                    indicator: BoxDecoration(),
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    tabAlignment: TabAlignment.start,
                    labelPadding: EdgeInsets.symmetric(horizontal: 4),
                    onTap: (index) {
                      setState(() {
                        selectedCategoryIndex = index;
                      });
                    },
                    isScrollable: true,
                    dividerHeight: 0,
                    tabs: categories.map((category) {
                      return TabCard(
                        category: category,
                        isSelected:
                            selectedCategoryIndex ==
                            categories.indexOf(category),
                      );
                    }).toList(),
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
