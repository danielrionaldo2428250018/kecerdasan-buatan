import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/analysis_models.dart';
import '../services/ai_service.dart' as ai_svc;
import '../services/heuristic_service.dart';
import '../services/storage_service.dart';

export '../services/ai_service.dart' show defaultModelFor;

Map<String, String>? _dotenvEnv() {
  try {
    return dotenv.env;
  } catch (_) {
    return null;
  }
}

class AppState extends ChangeNotifier {
  AppState(this._storage);

  final StorageService _storage;

  List<HistoryEntry> history = [];
  AnalysisResult? lastAnalysis;
  String lastOriginalText = '';
  bool darkMode = false;

  int mainTabIndex = 0;
  bool notificationsEnabled = true;

  AiProvider aiProvider = AiProvider.gemini;
  String model = '';
  String apiKeyOpenai = '';
  String apiKeyAnthropic = '';
  String apiKeyGemini = '';

  String? pendingInputText;
  bool pendingHeuristic = true;

  void queueSummarize(String text, bool heuristic) {
    pendingInputText = text;
    pendingHeuristic = heuristic;
    notifyListeners();
  }

  Future<void> load() async {
    history = _storage.loadHistory();
    darkMode = _storage.loadDarkMode();
    mainTabIndex = _storage.loadMainTabIndex();
    notificationsEnabled = _storage.loadNotificationsEnabled();
    aiProvider = parseProvider(_storage.loadProvider());
    model = _storage.loadModel();
    apiKeyOpenai = _storage.loadKeyOpenai();
    apiKeyAnthropic = _storage.loadKeyAnthropic();
    apiKeyGemini = _storage.loadKeyGemini();

    _mergeEnvKeys();
    // Hanya Gemini dari sistem (env / dart-define); tidak memakai penyedia lain di app ini.
    aiProvider = AiProvider.gemini;

    if (model.isEmpty) {
      final env = _dotenvEnv();
      final gm = env?['GEMINI_MODEL']?.trim();
      model = (gm != null && gm.isNotEmpty) ? gm : ai_svc.defaultModelFor(AiProvider.gemini);
    }

    notifyListeners();
  }

  void _mergeEnvKeys() {
    final env = _dotenvEnv();
    final envGemini = env?['GEMINI_API_KEY']?.trim() ?? '';
    final envOpen = env?['OPENAI_API_KEY']?.trim() ?? '';
    final envAnt = env?['ANTHROPIC_API_KEY']?.trim() ?? '';

    const defGemini = String.fromEnvironment('GEMINI_API_KEY', defaultValue: '');
    const defOpen = String.fromEnvironment('OPENAI_API_KEY', defaultValue: '');
    const defAnt = String.fromEnvironment('ANTHROPIC_API_KEY', defaultValue: '');

    if (apiKeyGemini.isEmpty && envGemini.isNotEmpty) apiKeyGemini = envGemini;
    if (apiKeyGemini.isEmpty && defGemini.isNotEmpty) apiKeyGemini = defGemini.trim();

    if (apiKeyOpenai.isEmpty && envOpen.isNotEmpty) apiKeyOpenai = envOpen;
    if (apiKeyOpenai.isEmpty && defOpen.isNotEmpty) apiKeyOpenai = defOpen.trim();

    if (apiKeyAnthropic.isEmpty && envAnt.isNotEmpty) apiKeyAnthropic = envAnt;
    if (apiKeyAnthropic.isEmpty && defAnt.isNotEmpty) apiKeyAnthropic = defAnt.trim();
  }

  /// Kunci Gemini tersedia (dari assets/.env, --dart-define, atau prefs lama).
  bool get systemGeminiConfigured => apiKeyGemini.trim().isNotEmpty;

  String resolveApiKeyFor(AiProvider p) {
    switch (p) {
      case AiProvider.openai:
        return apiKeyOpenai.trim();
      case AiProvider.anthropic:
        return apiKeyAnthropic.trim();
      case AiProvider.gemini:
        return apiKeyGemini.trim();
    }
  }

  String effectiveModel() {
    final m = model.trim();
    if (m.isNotEmpty) return m;
    return ai_svc.defaultModelFor(aiProvider);
  }

  Future<void> setDarkMode(bool v) async {
    darkMode = v;
    await _storage.saveDarkMode(v);
    notifyListeners();
  }

  Future<void> setMainTabIndex(int index) async {
    mainTabIndex = index.clamp(0, 3);
    await _storage.saveMainTabIndex(mainTabIndex);
    notifyListeners();
  }

  Future<void> setNotificationsEnabled(bool v) async {
    notificationsEnabled = v;
    await _storage.saveNotificationsEnabled(v);
    notifyListeners();
  }

  Future<void> setAiProvider(AiProvider p) async {
    aiProvider = p;
    await _storage.saveProvider(providerToString(p));
    notifyListeners();
  }

  Future<void> setModel(String m) async {
    model = m;
    await _storage.saveModel(m);
    notifyListeners();
  }

  Future<void> setApiKeys({
    required String openai,
    required String anthropic,
    required String gemini,
  }) async {
    apiKeyOpenai = openai;
    apiKeyAnthropic = anthropic;
    apiKeyGemini = gemini;
    await _storage.saveKeys(openai: openai, anthropic: anthropic, gemini: gemini);
    notifyListeners();
  }

  void restoreFromHistory(HistoryEntry e) {
    lastOriginalText = e.originalText;
    lastAnalysis = e.analysis ?? runHeuristicAnalysis(e.originalText);
    notifyListeners();
  }

  Future<void> addHistory(HistoryEntry e) async {
    history = [e, ...history.where((x) => x.id != e.id)];
    await _storage.saveHistory(history);
    notifyListeners();
  }

  Future<void> deleteHistory(String id) async {
    history = history.where((x) => x.id != id).toList();
    await _storage.saveHistory(history);
    notifyListeners();
  }

  Future<void> clearHistoryAndKeys() async {
    await _storage.clearAll();
    lastAnalysis = null;
    lastOriginalText = '';
    pendingInputText = null;
    await load();
  }

  String _makeId() =>
      '${DateTime.now().millisecondsSinceEpoch}-${math.Random().nextInt(1 << 30)}';

  Future<void> finalizeSummarize({
    required String originalText,
    required AnalysisResult analysis,
  }) async {
    lastOriginalText = originalText;
    lastAnalysis = analysis;

    final first = originalText.trim();
    final titleCandidate = first.split(RegExp(r'[.\n]')).first.trim();
    var title = titleCandidate.isEmpty ? 'Ringkasan dokumen' : titleCandidate;
    if (title.length > 56) title = '${title.substring(0, 53)}…';

    await addHistory(
      HistoryEntry(
        id: _makeId(),
        title: title,
        createdAt: DateTime.now().toUtc().toIso8601String(),
        preview: analysis.summaryText.length > 160
            ? '${analysis.summaryText.substring(0, 157)}…'
            : analysis.summaryText,
        originalText: originalText,
        summaryText: analysis.summaryText,
        wordsBefore: analysis.wordCountOriginal,
        wordsAfter: analysis.wordCountSummary,
        reductionPct: analysis.compressionPct,
        analysis: analysis,
      ),
    );

    pendingInputText = null;
  }

  /// Ringkasan AI: selalu Gemini dengan kunci sistem (bukan input pengguna).
  Future<String> summarizeWithSystemGemini(String text) async {
    final key = apiKeyGemini.trim();
    if (key.isEmpty) {
      throw Exception(
        'Gemini API key missing. Developer: set GEMINI_API_KEY in assets/.env or --dart-define.',
      );
    }
    final m = model.trim().isEmpty ? ai_svc.defaultModelFor(AiProvider.gemini) : model.trim();
    return ai_svc.summarizeGemini(text, key, m);
  }
}
