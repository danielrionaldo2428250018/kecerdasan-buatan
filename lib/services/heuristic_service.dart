import 'dart:math' as math;

import '../models/analysis_models.dart';
import 'text_utils.dart';

const double wFreq = 0.35;
const double wPos = 0.25;
const double wLen = 0.2;
const double wNum = 0.2;

ScoredSentence _scoreSentence(
  String text,
  int index,
  int total,
  Map<String, int> globalFreq,
  int maxGlobal,
) {
  final words = tokenizeWords(text);
  final wordCount = words.length;
  double freqComp = 0;
  for (final w in words) {
    if (w.length < 2) continue;
    freqComp += (globalFreq[w] ?? 0);
  }
  if (wordCount > 0) freqComp /= wordCount;
  final mg = maxGlobal > 0 ? maxGlobal : 1;
  freqComp = (freqComp / mg).clamp(0.0, 1.0);

  final pos = positionWeight(index, total);
  final len = lengthScoreWords(wordCount);
  final num = numbersScoreFor(text);

  final score = 100 * (wFreq * freqComp + wPos * pos + wLen * len + wNum * num);

  return ScoredSentence(
    index: index + 1,
    text: text,
    wordCount: wordCount,
    positionTag: sentencePositionTag(index, total),
    score: round1(score),
    breakdown: ScoreBreakdown(
      wordFreq: round1(freqComp * 100),
      position: round1(pos * 100),
      length: round1(len * 100),
      numbers: round1(num * 100),
    ),
  );
}

AnalysisResult runHeuristicAnalysis(String originalText) {
  final pieces = splitSentences(originalText);
  final total = pieces.length;
  final globalFreq = wordFrequencyScores(pieces);
  var maxG = 0;
  for (final v in globalFreq.values) {
    if (v > maxG) maxG = v;
  }

  final scored = <ScoredSentence>[
    for (var i = 0; i < pieces.length; i++) _scoreSentence(pieces[i], i, total, globalFreq, maxG),
  ];

  final sorted = [...scored]..sort((a, b) => b.score.compareTo(a.score));
  final idxPick =
      sorted.isEmpty ? 0 : math.min(sorted.length - 1, (sorted.length * 0.4).floor());
  final threshold =
      sorted.isEmpty ? 75.0 : math.max(55.0, sorted[idxPick].score);

  final targetWords = math.max(40, (countWords(originalText) * 0.35).floor());

  final selected = <ScoredSentence>[];
  var acc = 0;
  for (final s in sorted) {
    if (s.score >= threshold || acc < targetWords * 0.5) {
      selected.add(s);
      acc += s.wordCount;
      if (acc >= targetWords && selected.length >= 2) break;
    }
  }
  if (selected.isEmpty && sorted.isNotEmpty) {
    selected.add(sorted.first);
  }

  selected.sort((a, b) => a.index.compareTo(b.index));
  final selectedIndices = selected.map((s) => s.index - 1).toList();

  final summaryText = selected.map((s) => s.text).join(' ');

  final wordCountOriginal = countWords(originalText);
  final wordCountSummary = countWords(summaryText);
  final compressionPct = wordCountOriginal > 0
      ? ((1 - wordCountSummary / wordCountOriginal) * 100).round().clamp(0, 100)
      : 0;

  final accuracyEstimate = math.min(
    95,
    (72 +
            math.min(20, compressionPct / 3) +
            (selected.length > 2 ? 5 : 0))
        .round(),
  );

  return AnalysisResult(
    sentences: scored,
    threshold: round1(threshold),
    selectedIndices: selectedIndices,
    summaryText: summaryText,
    heuristicMode: true,
    wordCountOriginal: wordCountOriginal,
    sentenceCountOriginal: total,
    wordCountSummary: wordCountSummary,
    sentenceCountSummary: splitSentences(summaryText.trim()).length,
    compressionPct: compressionPct,
    accuracyEstimate: accuracyEstimate,
  );
}

AnalysisResult mergeAnalysisWithSummary(
  AnalysisResult base,
  String summaryText,
  bool heuristicMode,
) {
  final t = summaryText.trim();
  final wordCountSummary = countWords(t);
  final compressionPct = base.wordCountOriginal > 0
      ? ((1 - wordCountSummary / base.wordCountOriginal) * 100).round().clamp(0, 100)
      : 0;
  final acc = math.min(
    95,
    (75 + math.min(15, compressionPct / 4)).round(),
  );
  return AnalysisResult(
    sentences: base.sentences,
    threshold: base.threshold,
    selectedIndices: base.selectedIndices,
    summaryText: t,
    heuristicMode: heuristicMode,
    wordCountOriginal: base.wordCountOriginal,
    sentenceCountOriginal: base.sentenceCountOriginal,
    wordCountSummary: wordCountSummary,
    sentenceCountSummary: splitSentences(t).length,
    compressionPct: compressionPct,
    accuracyEstimate: acc,
  );
}
