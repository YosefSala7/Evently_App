// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Evently';

  @override
  String get welcomeHeader => 'Personalize Your Experience';

  @override
  String get welcomeDesc =>
      'Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get english => 'English';

  @override
  String get arabic => 'Arabic';

  @override
  String get dark => 'Dark';

  @override
  String get light => 'Light';

  @override
  String get next => 'Next';

  @override
  String get letsStart => 'Let\'s start';
}
