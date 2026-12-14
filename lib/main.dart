import 'package:bot_toast/bot_toast.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/provider/settings_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/routes/gen_routes.dart';
import 'package:evently/core/services/loading_services.dart';
import 'package:evently/core/theme/app_theme.dart';
import 'package:evently/firebase_options.dart';
import 'package:evently/modules/home/presenter/manager/data_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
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
    configLoading();
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(settingsProvider.languageCode),
      debugShowCheckedModeBanner: false,
      theme: settingsProvider.themeMode,
      darkTheme: AppTheme.darkTheme,
      initialRoute: AppRoutes.initRoute,
      onGenerateRoute: onGenerateRoute,
      builder: EasyLoading.init(builder: BotToastInit()),
    );
  }
}
