// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'AUTO-SUMMARY';

  @override
  String get appSubtitle =>
      'AI-powered text summarization using heuristic analysis.';

  @override
  String get navHome => 'Home';

  @override
  String get navHistory => 'History';

  @override
  String get navProfile => 'Profile';

  @override
  String get howItWorksTitle => 'How it works';

  @override
  String get howItWorksBody =>
      'Heuristic mode analyzes your text by scoring sentences based on importance factors like word frequency, position, and length. When AI is enabled, Gemini refines a concise summary while keeping the same analysis pipeline.';

  @override
  String get inputTextTitle => 'Input Text';

  @override
  String get inputHint =>
      'Paste or type your text here... The algorithm will analyze and extract the most important sentences to create a concise summary.';

  @override
  String charactersCount(int count) {
    return '$count characters';
  }

  @override
  String wordsCount(int count) {
    return '$count words';
  }

  @override
  String get heuristicModeTitle => 'Heuristic Mode';

  @override
  String get heuristicModeSubtitle => 'Smart sentence selection';

  @override
  String get summarizeButton => 'Summarize text';

  @override
  String get minTextError =>
      'Enter a bit more text to summarize (at least ~12 characters).';

  @override
  String get apiKeyError =>
      'AI mode needs a Gemini key in the developer build (assets/.env). Turn on Heuristic Mode to run offline.';

  @override
  String get aiKeyHint =>
      'Turn on Heuristic Mode, or add GEMINI_API_KEY to assets/.env for AI mode.';

  @override
  String get analyzingTitle => 'Analyzing Your Text';

  @override
  String get analyzingSubtitle =>
      'Using heuristic algorithms to extract key insights';

  @override
  String get stepSplit => 'Splitting text into sentences';

  @override
  String get stepScore => 'Scoring sentence importance';

  @override
  String get stepSelect => 'Selecting top sentences';

  @override
  String get stepGenerate => 'Generating summary';

  @override
  String get done => 'Done';

  @override
  String get processing => 'Processing…';

  @override
  String get progress => 'Progress';

  @override
  String get couldNotSummarize => 'Could not summarize';

  @override
  String get close => 'Close';

  @override
  String get geminiApiMissing =>
      'Gemini API key is missing. Set GEMINI_API_KEY in assets/.env or use Heuristic Mode.';

  @override
  String get geminiApiFailed =>
      'AI summarization failed. Check your connection or use Heuristic Mode.';

  @override
  String get summarizeFailed => 'Summarization failed. Please try again.';

  @override
  String get resultTitle => 'Summary Result';

  @override
  String get resultHeuristic => 'Generated using heuristic analysis';

  @override
  String get resultAiHeuristic => 'Generated using AI and heuristic analysis';

  @override
  String get summarySuccess => 'Summary Generated Successfully';

  @override
  String get summaryText => 'Summary Text';

  @override
  String get badgeHeuristic => 'Heuristic';

  @override
  String get badgeAi => 'AI Generated';

  @override
  String get words => 'Words';

  @override
  String get sentence => 'Sentence';

  @override
  String get sentences => 'Sentences';

  @override
  String get accuracy => 'Accuracy';

  @override
  String get copy => 'Copy';

  @override
  String get share => 'Share';

  @override
  String get resummarize => 'Re-summarize';

  @override
  String get copiedClipboard => 'Copied to clipboard.';

  @override
  String get noSummaryYet => 'No summary yet';

  @override
  String get startFromHome => 'Start from Home to create a new summary.';

  @override
  String get goHome => 'Go to Home';

  @override
  String get historyTitle => 'Summary History';

  @override
  String get historySubtitle => 'Your previous summaries';

  @override
  String get searchHint => 'Search your summaries...';

  @override
  String get statTotal => 'Total';

  @override
  String get statThisWeek => 'This Week';

  @override
  String get statThisMonth => 'This Month';

  @override
  String get noSummariesYet => 'No summaries yet';

  @override
  String get noMatches => 'No matches';

  @override
  String get historyEmptyHint => 'Summaries you create will appear here.';

  @override
  String get searchEmptyHint => 'Try a different search.';

  @override
  String get deleteEntryTitle => 'Delete entry?';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String wordsReduced(int before, int after) {
    return '$before — $after words';
  }

  @override
  String percentReduced(int pct) {
    return '$pct% reduced';
  }

  @override
  String get defaultDocumentTitle => 'Document summary';

  @override
  String get profileTitle => 'Profile';

  @override
  String get aiReady => 'AI summarization ready';

  @override
  String get aiNotInBuild => 'AI key not in build';

  @override
  String get aiReadyBody =>
      'Gemini is configured by the developer (bundled). Users do not enter an API key.';

  @override
  String get aiNotBody =>
      'Heuristic mode still works. For AI, set GEMINI_API_KEY in assets/.env.';

  @override
  String get appearanceSection => 'Appearance & preferences';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get aboutSection => 'About';

  @override
  String get privacy => 'Privacy';

  @override
  String get privacyBody => 'When AI is on, text is sent to Google Gemini.';

  @override
  String get help => 'Help';

  @override
  String get helpBody => 'Use Heuristic Mode on Home for offline summaries.';

  @override
  String get version => 'Version';

  @override
  String get clearHistory => 'Clear history';

  @override
  String get clearHistoryTitle => 'Clear local data?';

  @override
  String get clearHistoryBody =>
      'History on this device will be removed. Your summarization settings are kept.';

  @override
  String get historyCleared => 'History cleared.';

  @override
  String get language => 'Language';

  @override
  String get unknownLanguage => 'Unknown Language';

  @override
  String get english => 'English';

  @override
  String get indonesian => 'Indonesian';

  @override
  String get mandarin => 'Mandarin';

  @override
  String get korea => 'Korean';

  @override
  String get arab => 'Arabic';
}
