import 'package:evently/core/theme/app_theme.dart';
import 'package:evently/core/utils/shared_prefs_storage.dart';
import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier {
  String languageCode = "en";
  ThemeData themeMode = AppTheme.lightTheme;

  Future<void> setLanguage(String newCode) async {
    if (newCode == languageCode) return;
    languageCode = newCode;
    await SharedPrefsStorage.saveString("languageCode", newCode);
    notifyListeners();
  }

  Future<void> setTheme(ThemeData newTheme) async {
    if (newTheme == themeMode) return;
    themeMode = newTheme;
    await SharedPrefsStorage.saveBool("isDarkMode", isDarkMode());
    notifyListeners();
  }

  bool isDarkMode() {
    return themeMode == AppTheme.darkTheme;
  }
  bool isEnglish() {
    return languageCode == "en";
  }

  Future<void> loadLanguage() async {
    String languageCode =
        await SharedPrefsStorage.getString("languageCode") ?? "en";
    setLanguage(languageCode);
  }

  Future<void> loadTheme() async {
    bool isDarkMode = await SharedPrefsStorage.getBool("isDarkMode") ?? false;
    setTheme(isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme);
  }
}
