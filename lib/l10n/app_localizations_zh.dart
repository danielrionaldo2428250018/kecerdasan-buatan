// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'AUTO-SUMMARY';

  @override
  String get appSubtitle => '基于启发式分析的 AI 文本摘要。';

  @override
  String get navHome => '首页';

  @override
  String get navHistory => '历史';

  @override
  String get navProfile => '个人资料';

  @override
  String get howItWorksTitle => '工作原理';

  @override
  String get howItWorksBody =>
      '启发式模式根据词频、位置和长度等因素为句子评分。启用 AI 时，Gemini 会在同一分析流程下精炼摘要。';

  @override
  String get inputTextTitle => '输入文本';

  @override
  String get inputHint => '在此粘贴或输入文本……算法将分析并提取最重要的句子以生成简洁摘要。';

  @override
  String charactersCount(int count) {
    return '$count 个字符';
  }

  @override
  String wordsCount(int count) {
    return '$count 个词';
  }

  @override
  String get heuristicModeTitle => '启发式模式';

  @override
  String get heuristicModeSubtitle => '智能选句';

  @override
  String get summarizeButton => '摘要文本';

  @override
  String get minTextError => '请输入更多文本再摘要（至少约 12 个字符）。';

  @override
  String get apiKeyError =>
      'AI 模式需要开发者构建中的 Gemini 密钥（assets/.env）。可开启启发式模式离线使用。';

  @override
  String get aiKeyHint =>
      '开启启发式模式，或在 assets/.env 中添加 GEMINI_API_KEY 以使用 AI 模式。';

  @override
  String get analyzingTitle => '正在分析您的文本';

  @override
  String get analyzingSubtitle => '使用启发式算法提取关键信息';

  @override
  String get stepSplit => '将文本拆分为句子';

  @override
  String get stepScore => '评估句子重要性';

  @override
  String get stepSelect => '选择重要句子';

  @override
  String get stepGenerate => '生成摘要';

  @override
  String get done => '完成';

  @override
  String get processing => '处理中…';

  @override
  String get progress => '进度';

  @override
  String get couldNotSummarize => '无法生成摘要';

  @override
  String get close => '关闭';

  @override
  String get geminiApiMissing =>
      '缺少 Gemini API 密钥。请在 assets/.env 中设置 GEMINI_API_KEY，或使用启发式模式。';

  @override
  String get geminiApiFailed => 'AI 摘要失败。请检查网络或使用启发式模式。';

  @override
  String get summarizeFailed => '摘要失败，请重试。';

  @override
  String get resultTitle => '摘要结果';

  @override
  String get resultHeuristic => '使用启发式分析生成';

  @override
  String get resultAiHeuristic => '使用 AI 与启发式分析生成';

  @override
  String get summarySuccess => '摘要生成成功';

  @override
  String get summaryText => '摘要文本';

  @override
  String get badgeHeuristic => '启发式';

  @override
  String get badgeAi => 'AI 生成';

  @override
  String get words => '词数';

  @override
  String get sentence => '句';

  @override
  String get sentences => '句';

  @override
  String get accuracy => '准确度';

  @override
  String get copy => '复制';

  @override
  String get share => '分享';

  @override
  String get resummarize => '重新摘要';

  @override
  String get copiedClipboard => '已复制到剪贴板。';

  @override
  String get noSummaryYet => '尚无摘要';

  @override
  String get startFromHome => '从首页创建新摘要。';

  @override
  String get goHome => '返回首页';

  @override
  String get historyTitle => '摘要历史';

  @override
  String get historySubtitle => '您之前的摘要';

  @override
  String get searchHint => '搜索摘要...';

  @override
  String get statTotal => '总计';

  @override
  String get statThisWeek => '本周';

  @override
  String get statThisMonth => '本月';

  @override
  String get noSummariesYet => '尚无摘要';

  @override
  String get noMatches => '无匹配结果';

  @override
  String get historyEmptyHint => '您创建的摘要将显示在这里。';

  @override
  String get searchEmptyHint => '请尝试其他关键词。';

  @override
  String get deleteEntryTitle => '删除条目？';

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String wordsReduced(int before, int after) {
    return '$before — $after 词';
  }

  @override
  String percentReduced(int pct) {
    return '减少 $pct%';
  }

  @override
  String get defaultDocumentTitle => '文档摘要';

  @override
  String get profileTitle => '个人资料';

  @override
  String get aiReady => 'AI 摘要已就绪';

  @override
  String get aiNotInBuild => '构建中无 AI 密钥';

  @override
  String get aiReadyBody => 'Gemini 由开发者配置。用户无需输入 API 密钥。';

  @override
  String get aiNotBody => '启发式模式可离线使用。AI 请在 assets/.env 中设置 GEMINI_API_KEY。';

  @override
  String get appearanceSection => '外观与偏好';

  @override
  String get darkMode => '深色模式';

  @override
  String get aboutSection => '关于';

  @override
  String get privacy => '隐私';

  @override
  String get privacyBody => '启用 AI 时，文本将发送至 Google Gemini。';

  @override
  String get help => '帮助';

  @override
  String get helpBody => '在首页使用启发式模式进行离线摘要。';

  @override
  String get version => '版本';

  @override
  String get clearHistory => '清除历史';

  @override
  String get clearHistoryTitle => '清除本地数据？';

  @override
  String get clearHistoryBody => '将删除本设备上的历史记录。摘要设置会保留。';

  @override
  String get historyCleared => '历史已清除。';

  @override
  String get language => '语言';

  @override
  String get unknownLanguage => '未知语言';

  @override
  String get english => '英语';

  @override
  String get indonesian => '印尼语';

  @override
  String get mandarin => '中文';

  @override
  String get korea => '韩语';

  @override
  String get arab => '阿拉伯语';
}
