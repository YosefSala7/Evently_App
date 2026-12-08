import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class CustomSwitchButton extends StatelessWidget {
  new({
    super.key,
    required this.onTap,
    this.text,
    this.icon,
    required this.isSelected,
  });
  String? text;
  Image? icon;
  Function onTap;
  bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: () {
        onTap();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        width: 85,
        height: 35,
        alignment: .center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: isSelected
              ? AppColors.main(context)
              : AppColors.white,
        ),
        child: icon != null
            ? ColorFiltered(
                colorFilter: ColorFilter.mode(
                  isSelected
                      ? AppColors.white
                      : AppColors.main(context),
                  BlendMode.srcIn,
                ),
                child: icon!,
              )
            : Text(
                text ?? "",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isSelected
                      ? AppColors.white
                      : AppColors.main(context),
                ),
              ),
      ),
    );
  }
}
