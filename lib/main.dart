import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'providers/app_state.dart';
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

  final prefs = await SharedPreferences.getInstance();
  final storage = StorageService(prefs);
  final appState = AppState(storage);
  await appState.load();

  runApp(
    ChangeNotifierProvider.value(
      value: appState,
      child: const AutoSummaryApp(),
    ),
  );
}

class AutoSummaryApp extends StatelessWidget {
  const AutoSummaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    return MaterialApp(
      title: 'Auto Summary',
      debugShowCheckedModeBanner: false,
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
