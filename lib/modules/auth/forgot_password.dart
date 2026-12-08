import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/utils/extentions.dart';
import 'package:evently/core/widgets/app_elevated_button.dart';
import 'package:evently/core/widgets/custome_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    return Scaffold(
      appBar: CustomAppBar(title: "Forgot Password"),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 40,
          children: [
            Assets.images.changeSetting.image().darkModeWidget(
              isDarkMode: settingsProvider.isDarkMode(),
            ),
            AppElevatedButton(title: "Reset password", onTap: () {}),
          ],
        ),
      ),
    );
  }
}
