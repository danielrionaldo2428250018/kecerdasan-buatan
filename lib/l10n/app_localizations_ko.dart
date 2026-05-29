// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'AUTO-SUMMARY';

  @override
  String get appSubtitle => '휴리스틱 분석을 사용한 AI 텍스트 요약.';

  @override
  String get navHome => '홈';

  @override
  String get navHistory => '기록';

  @override
  String get navProfile => '프로필';

  @override
  String get howItWorksTitle => '작동 방식';

  @override
  String get howItWorksBody =>
      '휴리스틱 모드는 단어 빈도, 위치, 길이 등으로 문장을 평가합니다. AI가 켜지면 Gemini가 같은 분석 과정으로 요약을 다듬습니다.';

  @override
  String get inputTextTitle => '입력 텍스트';

  @override
  String get inputHint =>
      '여기에 텍스트를 붙여넣거나 입력하세요... 알고리즘이 중요한 문장을 추출해 간결한 요약을 만듭니다.';

  @override
  String charactersCount(int count) {
    return '$count자';
  }

  @override
  String wordsCount(int count) {
    return '$count단어';
  }

  @override
  String get heuristicModeTitle => '휴리스틱 모드';

  @override
  String get heuristicModeSubtitle => '스마트 문장 선택';

  @override
  String get summarizeButton => '텍스트 요약';

  @override
  String get minTextError => '요약할 텍스트를 더 입력하세요(최소 약 12자).';

  @override
  String get apiKeyError =>
      'AI 모드는 개발자 빌드의 Gemini 키(assets/.env)가 필요합니다. 오프라인은 휴리스틱 모드를 켜세요.';

  @override
  String get aiKeyHint =>
      '휴리스틱 모드를 켜거나 AI 모드를 위해 assets/.env에 GEMINI_API_KEY를 추가하세요.';

  @override
  String get analyzingTitle => '텍스트 분석 중';

  @override
  String get analyzingSubtitle => '휴리스틱 알고리즘으로 핵심 내용 추출';

  @override
  String get stepSplit => '텍스트를 문장으로 분할';

  @override
  String get stepScore => '문장 중요도 점수';

  @override
  String get stepSelect => '상위 문장 선택';

  @override
  String get stepGenerate => '요약 생성';

  @override
  String get done => '완료';

  @override
  String get processing => '처리 중…';

  @override
  String get progress => '진행률';

  @override
  String get couldNotSummarize => '요약할 수 없습니다';

  @override
  String get close => '닫기';

  @override
  String get geminiApiMissing =>
      'Gemini API 키가 없습니다. assets/.env에 GEMINI_API_KEY를 설정하거나 휴리스틱 모드를 사용하세요.';

  @override
  String get geminiApiFailed => 'AI 요약에 실패했습니다. 연결을 확인하거나 휴리스틱 모드를 사용하세요.';

  @override
  String get summarizeFailed => '요약에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get resultTitle => '요약 결과';

  @override
  String get resultHeuristic => '휴리스틱 분석으로 생성';

  @override
  String get resultAiHeuristic => 'AI 및 휴리스틱 분석으로 생성';

  @override
  String get summarySuccess => '요약이 성공적으로 생성되었습니다';

  @override
  String get summaryText => '요약 텍스트';

  @override
  String get badgeHeuristic => '휴리스틱';

  @override
  String get badgeAi => 'AI 생성';

  @override
  String get words => '단어';

  @override
  String get sentence => '문장';

  @override
  String get sentences => '문장';

  @override
  String get accuracy => '정확도';

  @override
  String get copy => '복사';

  @override
  String get share => '공유';

  @override
  String get resummarize => '다시 요약';

  @override
  String get copiedClipboard => '클립보드에 복사되었습니다.';

  @override
  String get noSummaryYet => '아직 요약이 없습니다';

  @override
  String get startFromHome => '홈에서 새 요약을 만드세요.';

  @override
  String get goHome => '홈으로';

  @override
  String get historyTitle => '요약 기록';

  @override
  String get historySubtitle => '이전 요약';

  @override
  String get searchHint => '요약 검색...';

  @override
  String get statTotal => '전체';

  @override
  String get statThisWeek => '이번 주';

  @override
  String get statThisMonth => '이번 달';

  @override
  String get noSummariesYet => '아직 요약이 없습니다';

  @override
  String get noMatches => '일치 항목 없음';

  @override
  String get historyEmptyHint => '만든 요약이 여기에 표시됩니다.';

  @override
  String get searchEmptyHint => '다른 검색어를 시도하세요.';

  @override
  String get deleteEntryTitle => '항목을 삭제할까요?';

  @override
  String get cancel => '취소';

  @override
  String get delete => '삭제';

  @override
  String wordsReduced(int before, int after) {
    return '$before — $after단어';
  }

  @override
  String percentReduced(int pct) {
    return '$pct% 감소';
  }

  @override
  String get defaultDocumentTitle => '문서 요약';

  @override
  String get profileTitle => '프로필';

  @override
  String get aiReady => 'AI 요약 준비됨';

  @override
  String get aiNotInBuild => '빌드에 AI 키 없음';

  @override
  String get aiReadyBody => 'Gemini는 개발자가 설정합니다. 사용자는 API 키를 입력하지 않습니다.';

  @override
  String get aiNotBody =>
      '휴리스틱 모드는 오프라인에서 작동합니다. AI는 assets/.env에 GEMINI_API_KEY를 설정하세요.';

  @override
  String get appearanceSection => '모양 및 환경설정';

  @override
  String get darkMode => '다크 모드';

  @override
  String get aboutSection => '정보';

  @override
  String get privacy => '개인정보';

  @override
  String get privacyBody => 'AI가 켜지면 텍스트가 Google Gemini로 전송됩니다.';

  @override
  String get help => '도움말';

  @override
  String get helpBody => '오프라인 요약은 홈에서 휴리스틱 모드를 사용하세요.';

  @override
  String get version => '버전';

  @override
  String get clearHistory => '기록 삭제';

  @override
  String get clearHistoryTitle => '로컬 데이터를 삭제할까요?';

  @override
  String get clearHistoryBody => '이 기기의 기록이 삭제됩니다. 요약 설정은 유지됩니다.';

  @override
  String get historyCleared => '기록이 삭제되었습니다.';

  @override
  String get language => '언어';

  @override
  String get unknownLanguage => '알 수 없는 언어';

  @override
  String get english => '영어';

  @override
  String get indonesian => '인도네시아어';

  @override
  String get mandarin => '중국어';

  @override
  String get korea => '한국어';

  @override
  String get arab => '아랍어';
}
