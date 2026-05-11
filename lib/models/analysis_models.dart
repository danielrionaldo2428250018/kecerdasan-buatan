enum AiProvider { openai, anthropic, gemini }

enum InsightTab { split, scoring, selection, summary }

class ScoreBreakdown {
  const ScoreBreakdown({
    required this.wordFreq,
    required this.position,
    required this.length,
    required this.numbers,
  });

  final double wordFreq;
  final double position;
  final double length;
  final double numbers;

  Map<String, dynamic> toJson() => {
        'wordFreq': wordFreq,
        'position': position,
        'length': length,
        'numbers': numbers,
      };

  factory ScoreBreakdown.fromJson(Map<String, dynamic> j) => ScoreBreakdown(
        wordFreq: (j['wordFreq'] as num).toDouble(),
        position: (j['position'] as num).toDouble(),
        length: (j['length'] as num).toDouble(),
        numbers: (j['numbers'] as num).toDouble(),
      );
}

class ScoredSentence {
  const ScoredSentence({
    required this.index,
    required this.text,
    required this.wordCount,
    required this.positionTag,
    required this.score,
    required this.breakdown,
  });

  final int index;
  final String text;
  final int wordCount;
  final String positionTag;
  final double score;
  final ScoreBreakdown breakdown;

  Map<String, dynamic> toJson() => {
        'index': index,
        'text': text,
        'wordCount': wordCount,
        'positionTag': positionTag,
        'score': score,
        'breakdown': breakdown.toJson(),
      };

  factory ScoredSentence.fromJson(Map<String, dynamic> j) => ScoredSentence(
        index: j['index'] as int,
        text: j['text'] as String,
        wordCount: j['wordCount'] as int,
        positionTag: j['positionTag'] as String,
        score: (j['score'] as num).toDouble(),
        breakdown: ScoreBreakdown.fromJson(j['breakdown'] as Map<String, dynamic>),
      );
}

class AnalysisResult {
  const AnalysisResult({
    required this.sentences,
    required this.threshold,
    required this.selectedIndices,
    required this.summaryText,
    required this.heuristicMode,
    required this.wordCountOriginal,
    required this.sentenceCountOriginal,
    required this.wordCountSummary,
    required this.sentenceCountSummary,
    required this.compressionPct,
    required this.accuracyEstimate,
  });

  final List<ScoredSentence> sentences;
  final double threshold;
  final List<int> selectedIndices;
  final String summaryText;
  final bool heuristicMode;
  final int wordCountOriginal;
  final int sentenceCountOriginal;
  final int wordCountSummary;
  final int sentenceCountSummary;
  final int compressionPct;
  final int accuracyEstimate;

  Map<String, dynamic> toJson() => {
        'sentences': sentences.map((e) => e.toJson()).toList(),
        'threshold': threshold,
        'selectedIndices': selectedIndices,
        'summaryText': summaryText,
        'heuristicMode': heuristicMode,
        'wordCountOriginal': wordCountOriginal,
        'sentenceCountOriginal': sentenceCountOriginal,
        'wordCountSummary': wordCountSummary,
        'sentenceCountSummary': sentenceCountSummary,
        'compressionPct': compressionPct,
        'accuracyEstimate': accuracyEstimate,
      };

  factory AnalysisResult.fromJson(Map<String, dynamic> j) => AnalysisResult(
        sentences: (j['sentences'] as List<dynamic>)
            .map((e) => ScoredSentence.fromJson(e as Map<String, dynamic>))
            .toList(),
        threshold: (j['threshold'] as num).toDouble(),
        selectedIndices: (j['selectedIndices'] as List<dynamic>).cast<int>(),
        summaryText: j['summaryText'] as String,
        heuristicMode: j['heuristicMode'] as bool,
        wordCountOriginal: j['wordCountOriginal'] as int,
        sentenceCountOriginal: j['sentenceCountOriginal'] as int,
        wordCountSummary: j['wordCountSummary'] as int,
        sentenceCountSummary: j['sentenceCountSummary'] as int,
        compressionPct: j['compressionPct'] as int,
        accuracyEstimate: j['accuracyEstimate'] as int,
      );
}

class HistoryEntry {
  const HistoryEntry({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.preview,
    required this.originalText,
    required this.summaryText,
    required this.wordsBefore,
    required this.wordsAfter,
    required this.reductionPct,
    this.analysis,
  });

  final String id;
  final String title;
  final String createdAt;
  final String preview;
  final String originalText;
  final String summaryText;
  final int wordsBefore;
  final int wordsAfter;
  final int reductionPct;
  final AnalysisResult? analysis;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'createdAt': createdAt,
        'preview': preview,
        'originalText': originalText,
        'summaryText': summaryText,
        'wordsBefore': wordsBefore,
        'wordsAfter': wordsAfter,
        'reductionPct': reductionPct,
        'analysis': analysis?.toJson(),
      };

  factory HistoryEntry.fromJson(Map<String, dynamic> j) => HistoryEntry(
        id: j['id'] as String,
        title: j['title'] as String,
        createdAt: j['createdAt'] as String,
        preview: j['preview'] as String,
        originalText: j['originalText'] as String,
        summaryText: j['summaryText'] as String,
        wordsBefore: j['wordsBefore'] as int,
        wordsAfter: j['wordsAfter'] as int,
        reductionPct: j['reductionPct'] as int,
        analysis: j['analysis'] != null
            ? AnalysisResult.fromJson(j['analysis'] as Map<String, dynamic>)
            : null,
      );
}
