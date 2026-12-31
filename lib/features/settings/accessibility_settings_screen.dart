import 'package:material_ui/material_ui.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';

/// Accessibility and internationalization preferences screen supporting
/// language selection, RTL layout preview, large text scaling, and screen
/// reader guidance.
class AccessibilitySettingsScreen extends StatefulWidget {
  const AccessibilitySettingsScreen({super.key});

  @override
  State<AccessibilitySettingsScreen> createState() =>
      _AccessibilitySettingsScreenState();
}

class _AccessibilitySettingsScreenState
    extends State<AccessibilitySettingsScreen> {
  AppLanguage _language = AppLanguage.english;
  double _textScale = 1.0;
  bool _screenReaderHints = true;

  @override
  Widget build(BuildContext context) {
    final l10n = CalloraLocalizations(_language);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Accessibility & Language')),
      body: SingleChildScrollView(
        padding: AppSpacing.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CalloraCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Language & Direction', style: textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  DropdownButtonFormField<AppLanguage>(
                    initialValue: _language,
                    decoration: const InputDecoration(
                      labelText: 'App Language',
                      prefixIcon: Icon(Icons.translate_outlined),
                    ),
                    items: AppLanguage.values
                        .map(
                          (lang) => DropdownMenuItem(
                            value: lang,
                            child: Text(lang.displayName),
                          ),
                        )
                        .toList(),
                    onChanged: (next) {
                      if (next != null) setState(() => _language = next);
                    },
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Layout direction: ${l10n.textDirection == TextDirection.rtl ? 'RTL (Right-to-Left)' : 'LTR (Left-to-Right)'}',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            CalloraCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Text Size (${_textScale.toStringAsFixed(1)}x)',
                    style: textTheme.titleMedium,
                  ),
                  Slider(
                    value: _textScale,
                    min: 1.0,
                    max: 1.6,
                    divisions: 6,
                    label: '${_textScale.toStringAsFixed(1)}x',
                    onChanged: (value) => setState(() => _textScale = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Enhanced screen-reader labels'),
                    subtitle: const Text(
                      'Provides descriptive announcements for alerts and actions.',
                    ),
                    value: _screenReaderHints,
                    onChanged: (v) => setState(() => _screenReaderHints = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Directionality(
              textDirection: l10n.textDirection,
              child: MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.linear(_textScale),
                ),
                child: Semantics(
                  label: 'Localized preview card',
                  child: CalloraCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.accessibility_new,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              l10n.text('contacts'),
                              style: textTheme.titleMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          l10n.text('safe_checkin'),
                          style: textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
