import 'package:bot_toast/bot_toast.dart';
import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

abstract class SnackBarSevices {
  static void showSuccessMeassage(String msg) {
    BotToast.showCustomNotification(
      toastBuilder: (void Function() cancleFunc) {
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: AppColors.success,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Flex(
            direction: Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                flex: 0,
                child: Assets.icons.successIcon.image(width: 24, height: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 1,
                child: Text(
                  msg,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF123524),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static void showWarningMeassage(String msg) {
    BotToast.showCustomNotification(
      toastBuilder: (void Function() cancleFunc) {
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.warning,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Flex(
            direction: Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                flex: 0,
                child: Assets.icons.warningIcon.image(width: 24, height: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 1,
                child: Text(
                  msg,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF4D2609),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static void showErrorMeassage(String msg) {
    BotToast.showCustomNotification(
      toastBuilder: (void Function() cancleFunc) {
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.error,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Flex(
            direction: Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                flex: 0,
                child: Assets.icons.errorIcon.image(width: 24, height: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 1,
                child: Text(
                  msg,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF5A1414),
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
