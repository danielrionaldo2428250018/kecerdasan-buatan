import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'l10n/app_localizations.dart';
import 'providers/app_state.dart';
import 'providers/locale_provider.dart';
import 'screens/main_shell.dart';
import 'screens/processing_screen.dart';
import 'screens/result_screen.dart';
import 'services/storage_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: 'assets/.env');
  } catch (_) {}

  final localeProvider = LocaleProvider();
  await localeProvider.ensureLoaded();

  final prefs = await SharedPreferences.getInstance();
  final storage = StorageService(prefs);
  final appState = AppState(storage);
  await appState.load();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: appState),
        ChangeNotifierProvider.value(value: localeProvider),
      ],
      child: const AutoSummaryApp(),
    ),
  );
}

class AutoSummaryApp extends StatelessWidget {
  const AutoSummaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final locale = context.watch<LocaleProvider>();
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      debugShowCheckedModeBanner: false,
      locale: locale.locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: (locales, supported) {
        for (final l in locales ?? const <Locale>[]) {
          for (final s in supported) {
            if (s.languageCode == l.languageCode) return s;
          }
        }
        return supported.first;
      },
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: app.darkMode ? ThemeMode.dark : ThemeMode.light,
      initialRoute: '/',
      routes: {
        '/': (_) => const MainShell(),
        '/processing': (_) => const ProcessingScreen(),
        '/result': (_) => const ResultScreen(),
      },
    );
  }
}
