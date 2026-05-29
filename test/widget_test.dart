import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:auto_summary/main.dart';
import 'package:auto_summary/providers/app_state.dart';
import 'package:auto_summary/providers/locale_provider.dart';
import 'package:auto_summary/services/storage_service.dart';

void main() {
  testWidgets('app loads home', (tester) async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final storage = StorageService(prefs);
    final appState = AppState(storage);
    await appState.load();

    final localeProvider = LocaleProvider();
    await localeProvider.ensureLoaded();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: appState),
          ChangeNotifierProvider.value(value: localeProvider),
        ],
        child: const AutoSummaryApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('AUTO-SUMMARY'), findsWidgets);
    expect(find.textContaining('Beranda'), findsWidgets);
  });
}
