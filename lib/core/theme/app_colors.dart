import 'package:evently/core/provider/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

abstract class AppColors {
  // Shared Colors
  static const Color disable = Color(0xFFB9B9B9);
  static const Color red = Color(0xFFFF3232);
  static const Color error = Color(0xFFFAD2CF);
  static const Color success = Color(0xFFCBEAD8);
  static const Color warning = Color(0xFFFDE3A7);
  static const Color white = Color(0xFFFFFFFF);

  // Light Mode Colors
  static const Color lightMain = Color(0xFF0E3A99);
  static const Color lightMainText = Color(0xFF1C1C1C);
  static const Color lightSecText = Color(0xFF686868);
  static const Color lightBackground = Color(0xFFf4f7ff);
  static const Color lightNavbarBackground = Colors.white;
  static const Color lightInputs = Color(0xFFFFFFFF);
  static const Color lightStroke = Color(0xFFF0F0F0);

  // Dark Mode Colors
  static const Color darkMain = Color(0xFF457AED);
  static const Color darkMainText = Color(0xFFFFFFFF);
  static const Color darkSecText = Color(0xFFD6D6D6);
  static const Color darkBackground = Color(0xFF000F30);
  static const Color darkNavbarBackground = Color(0xFF000F30);
  static const Color darkInputs = Color(0xFF001440);
  static const Color darkStroke = Color(0xFF002D8F);

  // Theme Based Colors
  static Color main(BuildContext context) =>
      Provider.of<SettingsProvider>(context, listen: false).isDarkMode()
      ? darkMain
      : lightMain;

  static Color mainText(BuildContext context) =>
      Provider.of<SettingsProvider>(context, listen: false).isDarkMode()
      ? darkMainText
      : lightMainText;

  static Color secText(BuildContext context) =>
      Provider.of<SettingsProvider>(context, listen: false).isDarkMode()
      ? darkSecText
      : lightSecText;

  static Color background(BuildContext context) =>
      Provider.of<SettingsProvider>(context, listen: false).isDarkMode()
      ? darkBackground
      : lightBackground;

  static Color inputs(BuildContext context) =>
      Provider.of<SettingsProvider>(context, listen: false).isDarkMode()
      ? darkInputs
      : lightInputs;

  static Color stroke(BuildContext context) =>
      Provider.of<SettingsProvider>(context, listen: false).isDarkMode()
      ? darkStroke
      : lightStroke;

  static Color navbarbackground(BuildContext context) =>
      Provider.of<SettingsProvider>(context, listen: false).isDarkMode()
      ? darkNavbarBackground
      : lightNavbarBackground;
}
