// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'AUTO-SUMMARY';

  @override
  String get appSubtitle =>
      'Ringkasan teks berbasis AI dengan analisis heuristik.';

  @override
  String get navHome => 'Beranda';

  @override
  String get navHistory => 'Riwayat';

  @override
  String get navProfile => 'Profil';

  @override
  String get howItWorksTitle => 'Cara kerja';

  @override
  String get howItWorksBody =>
      'Mode heuristik menganalisis teks dengan menilai kalimat berdasarkan frekuensi kata, posisi, dan panjang. Jika AI aktif, Gemini menyempurnakan ringkasan singkat dengan pipeline analisis yang sama.';

  @override
  String get inputTextTitle => 'Teks masukan';

  @override
  String get inputHint =>
      'Tempel atau ketik teks di sini... Algoritme menganalisis dan mengekstrak kalimat terpenting untuk ringkasan singkat.';

  @override
  String charactersCount(int count) {
    return '$count karakter';
  }

  @override
  String wordsCount(int count) {
    return '$count kata';
  }

  @override
  String get heuristicModeTitle => 'Mode heuristik';

  @override
  String get heuristicModeSubtitle => 'Seleksi kalimat cerdas';

  @override
  String get summarizeButton => 'Ringkas teks';

  @override
  String get minTextError =>
      'Masukkan sedikit lebih banyak teks (minimal ~12 karakter).';

  @override
  String get apiKeyError =>
      'Mode AI membutuhkan kunci Gemini di build pengembang (assets/.env). Aktifkan mode heuristik untuk offline.';

  @override
  String get aiKeyHint =>
      'Aktifkan mode heuristik, atau tambahkan GEMINI_API_KEY di assets/.env untuk mode AI.';

  @override
  String get analyzingTitle => 'Menganalisis teks Anda';

  @override
  String get analyzingSubtitle =>
      'Menggunakan algoritme heuristik untuk wawasan utama';

  @override
  String get stepSplit => 'Memecah teks menjadi kalimat';

  @override
  String get stepScore => 'Menilai pentingnya kalimat';

  @override
  String get stepSelect => 'Memilih kalimat teratas';

  @override
  String get stepGenerate => 'Membuat ringkasan';

  @override
  String get done => 'Selesai';

  @override
  String get processing => 'Memproses…';

  @override
  String get progress => 'Progres';

  @override
  String get couldNotSummarize => 'Gagal merangkum';

  @override
  String get close => 'Tutup';

  @override
  String get geminiApiMissing =>
      'Kunci API Gemini tidak ada. Set GEMINI_API_KEY di assets/.env atau gunakan mode heuristik.';

  @override
  String get geminiApiFailed =>
      'Ringkasan AI gagal. Periksa koneksi atau gunakan mode heuristik.';

  @override
  String get summarizeFailed => 'Ringkasan gagal. Silakan coba lagi.';

  @override
  String get resultTitle => 'Hasil ringkasan';

  @override
  String get resultHeuristic => 'Dibuat dengan analisis heuristik';

  @override
  String get resultAiHeuristic => 'Dibuat dengan AI dan analisis heuristik';

  @override
  String get summarySuccess => 'Ringkasan berhasil dibuat';

  @override
  String get summaryText => 'Teks ringkasan';

  @override
  String get badgeHeuristic => 'Heuristik';

  @override
  String get badgeAi => 'Dibuat AI';

  @override
  String get words => 'Kata';

  @override
  String get sentence => 'Kalimat';

  @override
  String get sentences => 'Kalimat';

  @override
  String get accuracy => 'Akurasi';

  @override
  String get copy => 'Salin';

  @override
  String get share => 'Bagikan';

  @override
  String get resummarize => 'Ringkas ulang';

  @override
  String get copiedClipboard => 'Disalin ke clipboard.';

  @override
  String get noSummaryYet => 'Belum ada ringkasan';

  @override
  String get startFromHome =>
      'Mulai dari Beranda untuk membuat ringkasan baru.';

  @override
  String get goHome => 'Ke beranda';

  @override
  String get historyTitle => 'Riwayat ringkasan';

  @override
  String get historySubtitle => 'Ringkasan Anda sebelumnya';

  @override
  String get searchHint => 'Cari ringkasan Anda...';

  @override
  String get statTotal => 'Total';

  @override
  String get statThisWeek => 'Minggu ini';

  @override
  String get statThisMonth => 'Bulan ini';

  @override
  String get noSummariesYet => 'Belum ada ringkasan';

  @override
  String get noMatches => 'Tidak cocok';

  @override
  String get historyEmptyHint =>
      'Ringkasan yang Anda buat akan muncul di sini.';

  @override
  String get searchEmptyHint => 'Coba kata kunci lain.';

  @override
  String get deleteEntryTitle => 'Hapus entri?';

  @override
  String get cancel => 'Batal';

  @override
  String get delete => 'Hapus';

  @override
  String wordsReduced(int before, int after) {
    return '$before — $after kata';
  }

  @override
  String percentReduced(int pct) {
    return '$pct% lebih ringkas';
  }

  @override
  String get defaultDocumentTitle => 'Ringkasan dokumen';

  @override
  String get profileTitle => 'Profil';

  @override
  String get aiReady => 'Ringkasan AI siap';

  @override
  String get aiNotInBuild => 'Kunci AI tidak ada di build';

  @override
  String get aiReadyBody =>
      'Gemini dikonfigurasi pengembang (bundel). Pengguna tidak memasukkan kunci API.';

  @override
  String get aiNotBody =>
      'Mode heuristik tetap berjalan. Untuk AI, set GEMINI_API_KEY di assets/.env.';

  @override
  String get appearanceSection => 'Tampilan & preferensi';

  @override
  String get darkMode => 'Mode gelap';

  @override
  String get aboutSection => 'Tentang';

  @override
  String get privacy => 'Privasi';

  @override
  String get privacyBody => 'Jika AI aktif, teks dikirim ke Google Gemini.';

  @override
  String get help => 'Bantuan';

  @override
  String get helpBody =>
      'Gunakan mode heuristik di Beranda untuk ringkasan offline.';

  @override
  String get version => 'Versi';

  @override
  String get clearHistory => 'Hapus riwayat';

  @override
  String get clearHistoryTitle => 'Hapus data lokal?';

  @override
  String get clearHistoryBody =>
      'Riwayat di perangkat ini akan dihapus. Pengaturan ringkasan tetap disimpan.';

  @override
  String get historyCleared => 'Riwayat dibersihkan.';

  @override
  String get language => 'Bahasa';

  @override
  String get unknownLanguage => 'Bahasa tidak dikenal';

  @override
  String get english => 'Inggris';

  @override
  String get indonesian => 'Indonesia';

  @override
  String get mandarin => 'Mandarin';

  @override
  String get korea => 'Korea';

  @override
  String get arab => 'Arab';
}
