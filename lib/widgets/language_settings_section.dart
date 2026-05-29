import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/locale_provider.dart';
import '../theme/app_theme.dart';
import 'section_header.dart';

/// Pemilih bahasa aplikasi.
class LanguageSettingsSection extends StatelessWidget {
  const LanguageSettingsSection({super.key});

  static const languageLocales = [
    Locale('id'),
    Locale('en'),
    Locale('ar'),
    Locale('ko'),
    Locale('zh'),
  ];

  static String languageLabel(AppLocalizations loc, String code) {
    switch (code) {
      case 'en':
        return loc.english;
      case 'id':
        return loc.indonesian;
      case 'ar':
        return loc.arab;
      case 'ko':
        return loc.korea;
      case 'zh':
        return loc.mandarin;
      default:
        return loc.unknownLanguage;
    }
  }

  static String nativeLanguageName(String code) {
    switch (code) {
      case 'id':
        return 'Bahasa Indonesia';
      case 'en':
        return 'English';
      case 'ar':
        return 'العربية';
      case 'ko':
        return '한국어';
      case 'zh':
        return '中文';
      default:
        return code;
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final provider = context.watch<LocaleProvider>();
    final selectedCode = provider.locale.languageCode;
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(title: loc.language, uppercase: false),
        const SizedBox(height: AppSpacing.sm),
        ...languageLocales.map((locale) {
          final code = locale.languageCode;
          return Card(
            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
            clipBehavior: Clip.antiAlias,
            child: RadioListTile<String>(
              title: Text(
                languageLabel(loc, code),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                nativeLanguageName(code),
                style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 13),
              ),
              value: code,
              groupValue: selectedCode,
              onChanged: (_) => provider.setLocale(locale),
            ),
          );
        }),
      ],
    );
  }
}
