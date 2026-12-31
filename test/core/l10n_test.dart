import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:callora/core/l10n/app_localizations.dart';

void main() {
  test('CalloraLocalizations returns localized strings and RTL for Arabic', () {
    const en = CalloraLocalizations(AppLanguage.english);
    expect(en.text('contacts'), 'Emergency Contacts');
    expect(en.textDirection, TextDirection.ltr);

    const ta = CalloraLocalizations(AppLanguage.tamil);
    expect(ta.text('alerts'), 'எச்சரிக்கைகள்');
    expect(ta.textDirection, TextDirection.ltr);

    const ar = CalloraLocalizations(AppLanguage.arabic);
    expect(ar.text('safe_checkin'), 'أنا بأمان');
    expect(ar.textDirection, TextDirection.rtl);
  });
}
