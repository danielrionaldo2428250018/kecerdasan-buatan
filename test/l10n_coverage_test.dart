import 'package:auto_summary/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:auto_summary/main.dart';
import 'package:auto_summary/providers/app_state.dart';
import 'package:auto_summary/providers/locale_provider.dart';
import 'package:auto_summary/services/storage_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('all supported locales have complete translations', () {
    const codes = ['id', 'en', 'ar', 'ko', 'zh'];
    for (final code in codes) {
      final loc = lookupAppLocalizations(Locale(code));
      expect(loc.navHome.isNotEmpty, true);
      expect(loc.navHistory.isNotEmpty, true);
      expect(loc.navProfile.isNotEmpty, true);
      expect(loc.summarizeButton.isNotEmpty, true);
      expect(loc.historyTitle.isNotEmpty, true);
      expect(loc.profileTitle.isNotEmpty, true);
      expect(loc.geminiApiMissing.isNotEmpty, true);
      expect(loc.summarizeFailed.isNotEmpty, true);
    }
  });

  testWidgets('switching locale updates home labels', (tester) async {
    const cases = <({String code, String homeNav, String historyNav, String profileNav})>[
      (code: 'id', homeNav: 'Beranda', historyNav: 'Riwayat', profileNav: 'Profil'),
      (code: 'en', homeNav: 'Home', historyNav: 'History', profileNav: 'Profile'),
      (code: 'ar', homeNav: 'الرئيسية', historyNav: 'السجل', profileNav: 'الملف الشخصي'),
      (code: 'ko', homeNav: '홈', historyNav: '기록', profileNav: '프로필'),
      (code: 'zh', homeNav: '首页', historyNav: '历史', profileNav: '个人资料'),
    ];

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final storage = StorageService(prefs);
    final appState = AppState(storage);
    await appState.load();

    for (final c in cases) {
      final localeProvider = LocaleProvider();
      await localeProvider.setLocale(Locale(c.code));

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: appState),
            ChangeNotifierProvider.value(value: localeProvider),
          ],
          child: const AutoSummaryApp(),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text(c.homeNav), findsOneWidget);
      expect(find.text(c.historyNav), findsOneWidget);
      expect(find.text(c.profileNav), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
    }
  });
}
