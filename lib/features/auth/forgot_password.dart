import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/utils/extentions.dart';
import 'package:evently/core/widgets/app_arrow_back.dart';
import 'package:evently/core/widgets/app_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 100,
        leading: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          child: AppArrowBack(
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ),
        title: Text(
          'Forgot Password',
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w500),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 40,
          children: [
            Assets.images.changeSetting.image().darkModeWidget(
              isDarkMode: settingsProvider.isDarkMode(),
            ),
            AppElevatedButton(title: "Reset password", onTap: (){})
          ],
        ),
      ),
    );
  }
}
