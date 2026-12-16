import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/features/favorite/presenter/screens/favorite_view.dart';
import 'package:evently/features/home/presenter/screens/home_view.dart';
import 'package:evently/features/profile/presenter/screens/profile_view.dart';

import 'package:flutter/material.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});
  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  List<Widget> list = [
    HomeView(),
    FavoriteView(),
    ProfileView(),
  ];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.main(context).withValues(alpha: 0.5),
              blurRadius: 12,
              spreadRadius: 0,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          elevation: 0,

          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.addEvent);
          },
          child: Icon(Icons.add),
        ),
      ),
      body: list[selectedIndex],
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        child: BottomNavigationBar(
          selectedLabelStyle: Theme.of(context).textTheme.bodySmall,
          unselectedLabelStyle: Theme.of(context).textTheme.bodySmall,
          type: BottomNavigationBarType.fixed,
          currentIndex: selectedIndex,
          onTap: (value) {
            setState(() {
              selectedIndex = value;
            });
          },
          iconSize: 24,
          unselectedItemColor: AppColors.disable,
          selectedItemColor: AppColors.main(context),
          backgroundColor: AppColors.navbarbackground(context),
          items: [
            BottomNavigationBarItem(
              icon: Assets.icons.homeOutlined.image(width: 24),
              activeIcon: Assets.icons.homeFilled.image(
                width: 24,
                color: AppColors.main(context),
              ),
              label: AppLocalizations.of(context)?.home,
            ),
            BottomNavigationBarItem(
              icon: Assets.icons.favoriteOutlined.image(width: 24),
              activeIcon: Assets.icons.favoriteFilled.image(
                width: 24,
                color: AppColors.main(context),
              ),
              label: AppLocalizations.of(context)?.favourite,
            ),
            BottomNavigationBarItem(
              icon: Assets.icons.profileOutlined.image(width: 24),
              activeIcon: Assets.icons.profileFilled.image(
                width: 24,
                color: AppColors.main(context),
              ),
              label: AppLocalizations.of(context)?.profile,
            ),
          ],
        ),
      ),
    );
  }
}
