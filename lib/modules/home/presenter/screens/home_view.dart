import 'package:evently/core/data/models/category_model.dart';
import 'package:evently/core/data/models/event_model.dart';
import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/theme/app_theme.dart';
import 'package:evently/modules/home/presenter/manager/data_provider.dart';
import 'package:evently/modules/home/presenter/widgets/event_card.dart';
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
    final categories = getCategories(context);
    final settingsProvider = Provider.of<SettingsProvider>(context);
    final dataProvider = Provider.of<DataProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          spacing: 24,
          children: [
            const SizedBox(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16),
                separatorBuilder: (context, index) {
                  return const SizedBox(height: 16);
                },
                itemCount: dataProvider.events.length,
                itemBuilder: (context, index) {
                  return EventCard(event: dataProvider.events[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
