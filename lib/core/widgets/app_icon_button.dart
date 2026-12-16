import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class AppIconButton extends StatelessWidget {
  final String icon;
  final VoidCallback? onTap;
  final Color? iconColor;
  final double iconSize;

  const AppIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.iconColor,
    this.iconSize = 24,
  });

  @override
  Widget build(BuildContext context) {
    final resolvedColor = iconColor ?? AppColors.main(context);

    return Bounceable(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        width: 35,
        height: 35,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppColors.inputs(context),
          border: Border.all(color: AppColors.stroke(context)),
        ),
        child: Image.asset(
          icon,
          color: iconColor,
          width: iconSize,
          height: iconSize,
        ),
      ),
    );
  }
}
