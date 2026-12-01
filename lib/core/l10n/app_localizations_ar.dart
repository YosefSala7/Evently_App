// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'إيفنتلي';

  @override
  String get welcomeHeader => 'خصص تجربتك';

  @override
  String get welcomeDesc =>
      'اختر المظهر واللغة المفضلين لديك للبدء بتجربة مريحة ومناسبة لذوقك.';

  @override
  String get language => 'اللغة';

  @override
  String get theme => 'المظهر';

  @override
  String get english => 'الإنجليزية';

  @override
  String get arabic => 'العربية';

  @override
  String get dark => 'داكن';

  @override
  String get light => 'فاتح';

  @override
  String get next => 'التالي';

  @override
  String get letsStart => 'هيا نبدأ';
}
