// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'AUTO-SUMMARY';

  @override
  String get appSubtitle =>
      'تلخيص النصوص بالذكاء الاصطناعي مع التحليل الاستدلالي.';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navHistory => 'السجل';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get howItWorksTitle => 'كيف يعمل';

  @override
  String get howItWorksBody =>
      'يحلل الوضع الاستدلالي النص بتقييم الجمل حسب تكرار الكلمات والموضع والطول. عند تفعيل الذكاء الاصطناعي، يحسّن Gemini الملخص مع الحفاظ على نفس خطوات التحليل.';

  @override
  String get inputTextTitle => 'نص الإدخال';

  @override
  String get inputHint =>
      'الصق أو اكتب النص هنا... سيحلل الخوارزمية الجمل الأهم لإنشاء ملخص موجز.';

  @override
  String charactersCount(int count) {
    return '$count حرف';
  }

  @override
  String wordsCount(int count) {
    return '$count كلمة';
  }

  @override
  String get heuristicModeTitle => 'الوضع الاستدلالي';

  @override
  String get heuristicModeSubtitle => 'اختيار ذكي للجمل';

  @override
  String get summarizeButton => 'تلخيص النص';

  @override
  String get minTextError =>
      'أدخل المزيد من النص للتلخيص (12 حرفاً على الأقل).';

  @override
  String get apiKeyError =>
      'يتطلب وضع الذكاء الاصطناعي مفتاح Gemini في نسخة المطور (assets/.env). فعّل الوضع الاستدلالي للعمل دون اتصال.';

  @override
  String get aiKeyHint =>
      'فعّل الوضع الاستدلالي، أو أضف GEMINI_API_KEY في assets/.env لوضع الذكاء الاصطناعي.';

  @override
  String get analyzingTitle => 'جارٍ تحليل النص';

  @override
  String get analyzingSubtitle =>
      'استخدام خوارزميات استدلالية لاستخراج النقاط الرئيسية';

  @override
  String get stepSplit => 'تقسيم النص إلى جمل';

  @override
  String get stepScore => 'تقييم أهمية الجمل';

  @override
  String get stepSelect => 'اختيار أهم الجمل';

  @override
  String get stepGenerate => 'إنشاء الملخص';

  @override
  String get done => 'تم';

  @override
  String get processing => 'جارٍ المعالجة…';

  @override
  String get progress => 'التقدم';

  @override
  String get couldNotSummarize => 'تعذر التلخيص';

  @override
  String get close => 'إغلاق';

  @override
  String get geminiApiMissing =>
      'مفتاح Gemini غير موجود. اضبط GEMINI_API_KEY في assets/.env أو استخدم الوضع الاستدلالي.';

  @override
  String get geminiApiFailed =>
      'فشل التلخيص بالذكاء الاصطناعي. تحقق من الاتصال أو استخدم الوضع الاستدلالي.';

  @override
  String get summarizeFailed => 'فشل التلخيص. يرجى المحاولة مرة أخرى.';

  @override
  String get resultTitle => 'نتيجة الملخص';

  @override
  String get resultHeuristic => 'تم الإنشاء بالتحليل الاستدلالي';

  @override
  String get resultAiHeuristic =>
      'تم الإنشاء بالذكاء الاصطناعي والتحليل الاستدلالي';

  @override
  String get summarySuccess => 'تم إنشاء الملخص بنجاح';

  @override
  String get summaryText => 'نص الملخص';

  @override
  String get badgeHeuristic => 'استدلالي';

  @override
  String get badgeAi => 'بالذكاء الاصطناعي';

  @override
  String get words => 'كلمات';

  @override
  String get sentence => 'جملة';

  @override
  String get sentences => 'جمل';

  @override
  String get accuracy => 'الدقة';

  @override
  String get copy => 'نسخ';

  @override
  String get share => 'مشاركة';

  @override
  String get resummarize => 'إعادة التلخيص';

  @override
  String get copiedClipboard => 'تم النسخ إلى الحافظة.';

  @override
  String get noSummaryYet => 'لا يوجد ملخص بعد';

  @override
  String get startFromHome => 'ابدأ من الرئيسية لإنشاء ملخص جديد.';

  @override
  String get goHome => 'إلى الرئيسية';

  @override
  String get historyTitle => 'سجل الملخصات';

  @override
  String get historySubtitle => 'ملخصاتك السابقة';

  @override
  String get searchHint => 'ابحث في ملخصاتك...';

  @override
  String get statTotal => 'الإجمالي';

  @override
  String get statThisWeek => 'هذا الأسبوع';

  @override
  String get statThisMonth => 'هذا الشهر';

  @override
  String get noSummariesYet => 'لا توجد ملخصات بعد';

  @override
  String get noMatches => 'لا توجد نتائج';

  @override
  String get historyEmptyHint => 'ستظهر الملخصات التي تنشئها هنا.';

  @override
  String get searchEmptyHint => 'جرّب كلمة بحث أخرى.';

  @override
  String get deleteEntryTitle => 'حذف العنصر؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String wordsReduced(int before, int after) {
    return '$before — $after كلمة';
  }

  @override
  String percentReduced(int pct) {
    return 'تقليل $pct%';
  }

  @override
  String get defaultDocumentTitle => 'ملخص المستند';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get aiReady => 'التلخيص بالذكاء الاصطناعي جاهز';

  @override
  String get aiNotInBuild => 'مفتاح الذكاء الاصطناعي غير موجود في النسخة';

  @override
  String get aiReadyBody =>
      'تم إعداد Gemini من قبل المطور. المستخدم لا يدخل مفتاح API.';

  @override
  String get aiNotBody =>
      'الوضع الاستدلالي يعمل دون اتصال. للذكاء الاصطناعي، اضبط GEMINI_API_KEY في assets/.env.';

  @override
  String get appearanceSection => 'المظهر والتفضيلات';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get aboutSection => 'حول';

  @override
  String get privacy => 'الخصوصية';

  @override
  String get privacyBody =>
      'عند تفعيل الذكاء الاصطناعي، يُرسل النص إلى Google Gemini.';

  @override
  String get help => 'مساعدة';

  @override
  String get helpBody =>
      'استخدم الوضع الاستدلالي في الرئيسية للتلخيص دون اتصال.';

  @override
  String get version => 'الإصدار';

  @override
  String get clearHistory => 'مسح السجل';

  @override
  String get clearHistoryTitle => 'مسح البيانات المحلية؟';

  @override
  String get clearHistoryBody =>
      'سيُحذف السجل من هذا الجهاز. تبقى إعدادات التلخيص.';

  @override
  String get historyCleared => 'تم مسح السجل.';

  @override
  String get language => 'اللغة';

  @override
  String get unknownLanguage => 'لغة غير معروفة';

  @override
  String get english => 'الإنجليزية';

  @override
  String get indonesian => 'الإندونيسية';

  @override
  String get mandarin => 'الصينية';

  @override
  String get korea => 'الكورية';

  @override
  String get arab => 'العربية';
}
