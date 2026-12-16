import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

extension DarkModeWidget on Widget {
  Widget darkModeWidget({required bool isDarkMode,Color? color}) {
    return isDarkMode
        ? ColorFiltered(
            colorFilter: ColorFilter.mode(color??AppColors.white, BlendMode.srcIn),
            child: this,
          )
        : this;
  }
}
