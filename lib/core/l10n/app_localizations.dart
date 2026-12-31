import 'package:material_ui/material_ui.dart';

/// Supported languages in Callora with text-direction metadata.
enum AppLanguage {
  english('en', 'English', TextDirection.ltr),
  tamil('ta', 'தமிழ் (Tamil)', TextDirection.ltr),
  arabic('ar', 'العربية (Arabic)', TextDirection.rtl);

  const AppLanguage(this.code, this.displayName, this.textDirection);

  final String code;
  final String displayName;
  final TextDirection textDirection;
}

/// Lightweight localization catalog for Callora core labels.
class CalloraLocalizations {
  const CalloraLocalizations(this.language);

  final AppLanguage language;

  static const Map<AppLanguage, Map<String, String>> _strings = {
    AppLanguage.english: {
      'app_name': 'Callora',
      'dashboard': 'Dashboard',
      'community': 'Community',
      'contacts': 'Emergency Contacts',
      'alerts': 'Alerts',
      'safe_checkin': 'I am safe',
    },
    AppLanguage.tamil: {
      'app_name': 'Callora',
      'dashboard': 'முகப்பு',
      'community': 'சமூகம்',
      'contacts': 'அவசர தொடர்புகள்',
      'alerts': 'எச்சரிக்கைகள்',
      'safe_checkin': 'நான் பாதுகாப்பாக உள்ளேன்',
    },
    AppLanguage.arabic: {
      'app_name': 'Callora',
      'dashboard': 'لوحة التحكم',
      'community': 'المجتمع',
      'contacts': 'جهات اتصال الطوارئ',
      'alerts': 'التنبيهات',
      'safe_checkin': 'أنا بأمان',
    },
  };

  String text(String key) =>
      _strings[language]?[key] ?? _strings[AppLanguage.english]![key] ?? key;

  TextDirection get textDirection => language.textDirection;
}
