import 'package:evently/core/provider/settings_provider.dart'
    show SettingsProvider;
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/widgets/app_arrow_back.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  new({required this.title, this.actions});
  final String title;
  final List<Widget>? actions;
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) {
    SettingsProvider settingsProvider = Provider.of<SettingsProvider>(context);

    return Directionality(
      textDirection: .ltr,
      child: AppBar(
        actionsPadding: EdgeInsets.symmetric(horizontal: 16),
        leadingWidth: 51,
        systemOverlayStyle: settingsProvider.isDarkMode()
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16, top: 10, bottom: 10),
          child: AppArrowBack(
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: AppColors.mainText(context),
          ),
        ),
        actions: actions,
      ),
    );
  }
}
