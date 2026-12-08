import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class AppArrowBack extends StatelessWidget {
  const AppArrowBack({super.key, this.onTap});
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 30.0),
        child: Container(
          padding: EdgeInsets.all(4),

          width: 35,
          height: 35,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: AppColors.inputs(context),
            border: Border.all(color: AppColors.stroke(context)),
          ),
          child: Assets.icons.arrowLeft.svg(
            width: 24,
            height: 24,
            color: AppColors.main(context),
          ),
        ),
      ),
    );
  }
}
