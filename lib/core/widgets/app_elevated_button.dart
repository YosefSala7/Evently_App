import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppElevatedButton extends StatelessWidget {
  new({super.key, required this.title, required this.onTap});
  String title;
  Function onTap;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(.infinity, 50)
      ),
      onPressed: () {
        onTap();
      },
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge
            ?.copyWith(color: AppColors.white),
      ),
    );
  }
}
