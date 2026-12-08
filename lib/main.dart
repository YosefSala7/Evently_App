import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/routes/gen_routes.dart';
import 'package:evently/core/theme/app_theme.dart';
import 'package:evently/modules/home/presenter/manager/data_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  runApp(
    ChangeNotifierProvider(
      create: (context) => SettingsProvider()
        ..loadLanguage()
        ..loadTheme(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsProvider = Provider.of<SettingsProvider>(context);
    return ChangeNotifierProvider(
      create: (context) => DataProvider(),
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale(settingsProvider.languageCode),
        debugShowCheckedModeBanner: false,
        theme: settingsProvider.themeMode,
        darkTheme: AppTheme.darkTheme,
        initialRoute: AppRoutes.initRoute,
        onGenerateRoute: onGenerateRoute,
      ),
    );
  }
}