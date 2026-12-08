import 'package:evently/core/gen/assets.gen.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/utils/extentions.dart';
import 'package:evently/core/utils/shared_prefs_storage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
    Future.delayed(const Duration(seconds: 3), () async {
      if (!mounted) return;
      final isFirstTime =
          await SharedPrefsStorage.getBool('isFirstTime') ?? true;
      Navigator.pushReplacementNamed(
        context,
        isFirstTime ? AppRoutes.welcomeScreenRoute : AppRoutes.signInRoute,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(35.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Assets.images.evently.image().darkModeWidget(
              isDarkMode: settingsProvider.isDarkMode(),color: AppColors.darkMain
            ),
          ],
        ),
      ),
    );
  }
}
