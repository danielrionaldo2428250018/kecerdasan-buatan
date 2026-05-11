import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/analysis_models.dart';

const _kHistory = 'auto_summary_history_v1';
const _kDark = 'auto_summary_dark_v1';
const _kProvider = 'auto_summary_ai_provider_v1';
const _kModel = 'auto_summary_ai_model_v1';
const _kKeyOpenai = 'auto_summary_key_openai_v1';
const _kKeyAnthropic = 'auto_summary_key_anthropic_v1';
const _kKeyGemini = 'auto_summary_key_gemini_v1';
const _kMainTab = 'auto_summary_main_tab_v1';
const _kNotifications = 'auto_summary_notifications_v1';

class StorageService {
  StorageService(this._prefs);

  final SharedPreferences _prefs;

  List<HistoryEntry> loadHistory() {
    final raw = _prefs.getString(_kHistory);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list.map((e) => HistoryEntry.fromJson(e as Map<String, dynamic>)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveHistory(List<HistoryEntry> entries) async {
    await _prefs.setString(
      _kHistory,
      jsonEncode(entries.map((e) => e.toJson()).toList()),
    );
  }

  bool loadDarkMode() => _prefs.getBool(_kDark) ?? false;

  Future<void> saveDarkMode(bool v) => _prefs.setBool(_kDark, v);

  String loadProvider() => _prefs.getString(_kProvider) ?? 'gemini';

  Future<void> saveProvider(String v) => _prefs.setString(_kProvider, v);

  String loadModel() => _prefs.getString(_kModel) ?? '';

  Future<void> saveModel(String v) => _prefs.setString(_kModel, v);

  String loadKeyOpenai() => _prefs.getString(_kKeyOpenai) ?? '';

  String loadKeyAnthropic() => _prefs.getString(_kKeyAnthropic) ?? '';

  String loadKeyGemini() => _prefs.getString(_kKeyGemini) ?? '';

  Future<void> saveKeys({
    required String openai,
    required String anthropic,
    required String gemini,
  }) async {
    await _prefs.setString(_kKeyOpenai, openai);
    await _prefs.setString(_kKeyAnthropic, anthropic);
    await _prefs.setString(_kKeyGemini, gemini);
  }

  Future<void> clearAll() async {
    await _prefs.remove(_kHistory);
    await _prefs.remove(_kKeyOpenai);
    await _prefs.remove(_kKeyAnthropic);
    await _prefs.remove(_kKeyGemini);
  }

  int loadMainTabIndex() => (_prefs.getInt(_kMainTab) ?? 0).clamp(0, 3);

  Future<void> saveMainTabIndex(int index) => _prefs.setInt(_kMainTab, index.clamp(0, 3));

  bool loadNotificationsEnabled() => _prefs.getBool(_kNotifications) ?? true;

  Future<void> saveNotificationsEnabled(bool v) => _prefs.setBool(_kNotifications, v);
}

AiProvider parseProvider(String s) {
  switch (s) {
    case 'openai':
      return AiProvider.openai;
    case 'anthropic':
      return AiProvider.anthropic;
    case 'gemini':
    default:
      return AiProvider.gemini;
  }
}

String providerToString(AiProvider p) {
  switch (p) {
    case AiProvider.openai:
      return 'openai';
    case AiProvider.anthropic:
      return 'anthropic';
    case AiProvider.gemini:
      return 'gemini';
  }
}
