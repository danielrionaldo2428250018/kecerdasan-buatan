import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('id'),
    Locale('ko'),
    Locale('zh')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'AUTO-SUMMARY'**
  String get appTitle;

  /// No description provided for @appSubtitle.
  ///
  /// In en, this message translates to:
  /// **'AI-powered text summarization using heuristic analysis.'**
  String get appSubtitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navHistory;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @howItWorksTitle.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get howItWorksTitle;

  /// No description provided for @howItWorksBody.
  ///
  /// In en, this message translates to:
  /// **'Heuristic mode analyzes your text by scoring sentences based on importance factors like word frequency, position, and length. When AI is enabled, Gemini refines a concise summary while keeping the same analysis pipeline.'**
  String get howItWorksBody;

  /// No description provided for @inputTextTitle.
  ///
  /// In en, this message translates to:
  /// **'Input Text'**
  String get inputTextTitle;

  /// No description provided for @inputHint.
  ///
  /// In en, this message translates to:
  /// **'Paste or type your text here... The algorithm will analyze and extract the most important sentences to create a concise summary.'**
  String get inputHint;

  /// No description provided for @charactersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} characters'**
  String charactersCount(int count);

  /// No description provided for @wordsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} words'**
  String wordsCount(int count);

  /// No description provided for @heuristicModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Heuristic Mode'**
  String get heuristicModeTitle;

  /// No description provided for @heuristicModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Smart sentence selection'**
  String get heuristicModeSubtitle;

  /// No description provided for @summarizeButton.
  ///
  /// In en, this message translates to:
  /// **'Summarize text'**
  String get summarizeButton;

  /// No description provided for @minTextError.
  ///
  /// In en, this message translates to:
  /// **'Enter a bit more text to summarize (at least ~12 characters).'**
  String get minTextError;

  /// No description provided for @apiKeyError.
  ///
  /// In en, this message translates to:
  /// **'AI mode needs a Gemini key in the developer build (assets/.env). Turn on Heuristic Mode to run offline.'**
  String get apiKeyError;

  /// No description provided for @aiKeyHint.
  ///
  /// In en, this message translates to:
  /// **'Turn on Heuristic Mode, or add GEMINI_API_KEY to assets/.env for AI mode.'**
  String get aiKeyHint;

  /// No description provided for @analyzingTitle.
  ///
  /// In en, this message translates to:
  /// **'Analyzing Your Text'**
  String get analyzingTitle;

  /// No description provided for @analyzingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Using heuristic algorithms to extract key insights'**
  String get analyzingSubtitle;

  /// No description provided for @stepSplit.
  ///
  /// In en, this message translates to:
  /// **'Splitting text into sentences'**
  String get stepSplit;

  /// No description provided for @stepScore.
  ///
  /// In en, this message translates to:
  /// **'Scoring sentence importance'**
  String get stepScore;

  /// No description provided for @stepSelect.
  ///
  /// In en, this message translates to:
  /// **'Selecting top sentences'**
  String get stepSelect;

  /// No description provided for @stepGenerate.
  ///
  /// In en, this message translates to:
  /// **'Generating summary'**
  String get stepGenerate;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing…'**
  String get processing;

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progress;

  /// No description provided for @couldNotSummarize.
  ///
  /// In en, this message translates to:
  /// **'Could not summarize'**
  String get couldNotSummarize;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @geminiApiMissing.
  ///
  /// In en, this message translates to:
  /// **'Gemini API key is missing. Set GEMINI_API_KEY in assets/.env or use Heuristic Mode.'**
  String get geminiApiMissing;

  /// No description provided for @geminiApiFailed.
  ///
  /// In en, this message translates to:
  /// **'AI summarization failed. Check your connection or use Heuristic Mode.'**
  String get geminiApiFailed;

  /// No description provided for @summarizeFailed.
  ///
  /// In en, this message translates to:
  /// **'Summarization failed. Please try again.'**
  String get summarizeFailed;

  /// No description provided for @resultTitle.
  ///
  /// In en, this message translates to:
  /// **'Summary Result'**
  String get resultTitle;

  /// No description provided for @resultHeuristic.
  ///
  /// In en, this message translates to:
  /// **'Generated using heuristic analysis'**
  String get resultHeuristic;

  /// No description provided for @resultAiHeuristic.
  ///
  /// In en, this message translates to:
  /// **'Generated using AI and heuristic analysis'**
  String get resultAiHeuristic;

  /// No description provided for @summarySuccess.
  ///
  /// In en, this message translates to:
  /// **'Summary Generated Successfully'**
  String get summarySuccess;

  /// No description provided for @summaryText.
  ///
  /// In en, this message translates to:
  /// **'Summary Text'**
  String get summaryText;

  /// No description provided for @badgeHeuristic.
  ///
  /// In en, this message translates to:
  /// **'Heuristic'**
  String get badgeHeuristic;

  /// No description provided for @badgeAi.
  ///
  /// In en, this message translates to:
  /// **'AI Generated'**
  String get badgeAi;

  /// No description provided for @words.
  ///
  /// In en, this message translates to:
  /// **'Words'**
  String get words;

  /// No description provided for @sentence.
  ///
  /// In en, this message translates to:
  /// **'Sentence'**
  String get sentence;

  /// No description provided for @sentences.
  ///
  /// In en, this message translates to:
  /// **'Sentences'**
  String get sentences;

  /// No description provided for @accuracy.
  ///
  /// In en, this message translates to:
  /// **'Accuracy'**
  String get accuracy;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @resummarize.
  ///
  /// In en, this message translates to:
  /// **'Re-summarize'**
  String get resummarize;

  /// No description provided for @copiedClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard.'**
  String get copiedClipboard;

  /// No description provided for @noSummaryYet.
  ///
  /// In en, this message translates to:
  /// **'No summary yet'**
  String get noSummaryYet;

  /// No description provided for @startFromHome.
  ///
  /// In en, this message translates to:
  /// **'Start from Home to create a new summary.'**
  String get startFromHome;

  /// No description provided for @goHome.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get goHome;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Summary History'**
  String get historyTitle;

  /// No description provided for @historySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your previous summaries'**
  String get historySubtitle;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search your summaries...'**
  String get searchHint;

  /// No description provided for @statTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get statTotal;

  /// No description provided for @statThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get statThisWeek;

  /// No description provided for @statThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get statThisMonth;

  /// No description provided for @noSummariesYet.
  ///
  /// In en, this message translates to:
  /// **'No summaries yet'**
  String get noSummariesYet;

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get noMatches;

  /// No description provided for @historyEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Summaries you create will appear here.'**
  String get historyEmptyHint;

  /// No description provided for @searchEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Try a different search.'**
  String get searchEmptyHint;

  /// No description provided for @deleteEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete entry?'**
  String get deleteEntryTitle;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @wordsReduced.
  ///
  /// In en, this message translates to:
  /// **'{before} — {after} words'**
  String wordsReduced(int before, int after);

  /// No description provided for @percentReduced.
  ///
  /// In en, this message translates to:
  /// **'{pct}% reduced'**
  String percentReduced(int pct);

  /// No description provided for @defaultDocumentTitle.
  ///
  /// In en, this message translates to:
  /// **'Document summary'**
  String get defaultDocumentTitle;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @aiReady.
  ///
  /// In en, this message translates to:
  /// **'AI summarization ready'**
  String get aiReady;

  /// No description provided for @aiNotInBuild.
  ///
  /// In en, this message translates to:
  /// **'AI key not in build'**
  String get aiNotInBuild;

  /// No description provided for @aiReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Gemini is configured by the developer (bundled). Users do not enter an API key.'**
  String get aiReadyBody;

  /// No description provided for @aiNotBody.
  ///
  /// In en, this message translates to:
  /// **'Heuristic mode still works. For AI, set GEMINI_API_KEY in assets/.env.'**
  String get aiNotBody;

  /// No description provided for @appearanceSection.
  ///
  /// In en, this message translates to:
  /// **'Appearance & preferences'**
  String get appearanceSection;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// No description provided for @aboutSection.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutSection;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'When AI is on, text is sent to Google Gemini.'**
  String get privacyBody;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @helpBody.
  ///
  /// In en, this message translates to:
  /// **'Use Heuristic Mode on Home for offline summaries.'**
  String get helpBody;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @clearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear history'**
  String get clearHistory;

  /// No description provided for @clearHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear local data?'**
  String get clearHistoryTitle;

  /// No description provided for @clearHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'History on this device will be removed. Your summarization settings are kept.'**
  String get clearHistoryBody;

  /// No description provided for @historyCleared.
  ///
  /// In en, this message translates to:
  /// **'History cleared.'**
  String get historyCleared;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @unknownLanguage.
  ///
  /// In en, this message translates to:
  /// **'Unknown Language'**
  String get unknownLanguage;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @indonesian.
  ///
  /// In en, this message translates to:
  /// **'Indonesian'**
  String get indonesian;

  /// No description provided for @mandarin.
  ///
  /// In en, this message translates to:
  /// **'Mandarin'**
  String get mandarin;

  /// No description provided for @korea.
  ///
  /// In en, this message translates to:
  /// **'Korean'**
  String get korea;

  /// No description provided for @arab.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arab;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'id', 'ko', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
    case 'ko':
      return AppLocalizationsKo();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
