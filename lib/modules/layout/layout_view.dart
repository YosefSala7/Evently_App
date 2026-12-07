import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});
  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  List<Widget> list = [
    Center(child: Text("Home")),
    Center(child: Text("Favorite")),
    Center(child: Text("Profile")),
  ];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        elevation: 1,
        onPressed: () {},
        child: Icon(Icons.add),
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
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Assets.icons.favoriteOutlined.image(width: 24),
              activeIcon: Assets.icons.favoriteFilled.image(
                width: 24,
                color: AppColors.main(context),
              ),
              label: "Favorite",
            ),
            BottomNavigationBarItem(
              icon: Assets.icons.profileOutlined.image(width: 24),
              activeIcon: Assets.icons.profileFilled.image(
                width: 24,
                color: AppColors.main(context),
              ),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
