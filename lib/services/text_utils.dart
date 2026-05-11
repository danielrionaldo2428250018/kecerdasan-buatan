import 'dart:math' as math;

final Set<String> stopWords = {
  'the', 'a', 'an', 'and', 'or', 'but', 'in', 'on', 'at', 'to', 'for', 'of', 'with', 'by',
  'is', 'are', 'was', 'were', 'be', 'been', 'being', 'have', 'has', 'had', 'do', 'does', 'did',
  'will', 'would', 'could', 'should', 'may', 'might', 'must', 'can', 'this', 'that', 'these', 'those',
  'it', 'its', 'they', 'them', 'their', 'there', 'here', 'from', 'as', 'into', 'about', 'than',
  'yang', 'dan', 'di', 'ke', 'dari', 'untuk', 'dengan', 'pada', 'adalah', 'atau', 'akan', 'telah',
  'sudah', 'tidak', 'juga', 'dalam', 'sebagai', 'oleh', 'itu', 'ini', 'mereka', 'kita', 'kami',
};

List<String> tokenizeWords(String text) {
  final cleaned = text
      .toLowerCase()
      .replaceAll(RegExp(r'[^\p{L}\p{N}\s]', unicode: true), ' ');
  return cleaned.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
}

int countWords(String text) {
  final t = text.trim();
  if (t.isEmpty) return 0;
  return tokenizeWords(t).length;
}

List<String> splitSentences(String text) {
  final raw = text.replaceAll(RegExp(r'\s+'), ' ').trim();
  if (raw.isEmpty) return [];
  final parts =
      raw.split(RegExp(r'(?<=[.!?])\s+')).map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
  if (parts.length <= 1 && raw.isNotEmpty) return [raw];
  return parts;
}

Map<String, int> wordFrequencyScores(List<String> sentences) {
  final freq = <String, int>{};
  for (final s in sentences) {
    for (final w in tokenizeWords(s)) {
      if (w.length < 2 || stopWords.contains(w)) continue;
      freq[w] = (freq[w] ?? 0) + 1;
    }
  }
  return freq;
}

double positionWeight(int index, int total) {
  if (total <= 1) return 1;
  final t = index / (total - 1);
  final bump = (index == 0 || index == total - 1) ? 0.15 : 0.0;
  return 0.55 + 0.45 * math.cos(t * math.pi) + bump;
}

double lengthScoreWords(int wordCount) {
  const ideal = 14;
  final d = (wordCount - ideal).abs();
  return (1 - d / 25).clamp(0.0, 1.0);
}

double numbersScoreFor(String text) {
  final m = RegExp(r'[\d.%$€£]').allMatches(text);
  if (m.isEmpty) return 0;
  return (m.length / 8).clamp(0.0, 1.0);
}

String sentencePositionTag(int index, int total) {
  if (total <= 1) return 'middle position';
  final r = index / (total - 1);
  if (r < 0.33) return 'early position';
  if (r > 0.66) return 'late position';
  return 'middle position';
}

double round1(double x) => (x * 10).roundToDouble() / 10;
