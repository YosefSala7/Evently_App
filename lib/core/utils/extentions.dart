import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

extension DarkModeWidget on Widget {
  Widget darkModeWidget(bool isDarkMode) {
    return isDarkMode
        ? ColorFiltered(
            colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
            child: this,
          )
        : this;
  }
}
