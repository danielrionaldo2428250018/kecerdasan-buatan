import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Simpan & terapkan locale UI aplikasi.
class LocaleProvider extends ChangeNotifier {
  LocaleProvider();

  Locale _locale = const Locale('id');
  bool _ready = false;

  Locale get locale => _locale;

  bool get isReady => _ready;

  static const supportedCodes = ['id', 'en', 'ar', 'ko', 'zh'];

  static String normalizeCode(String? code) {
    final c = (code ?? 'id').toLowerCase();
    return supportedCodes.contains(c) ? c : 'id';
  }

  /// Muat bahasa tersimpan sebelum UI pertama tampil.
  Future<void> ensureLoaded() async {
    if (_ready) return;
    final prefs = await SharedPreferences.getInstance();
    _locale = Locale(normalizeCode(prefs.getString('locale')));
    _ready = true;
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    final code = normalizeCode(locale.languageCode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', code);
    _locale = Locale(code);
    _ready = true;
    notifyListeners();
  }
}
