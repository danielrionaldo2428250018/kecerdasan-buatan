import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/analysis_models.dart';
import '../providers/app_state.dart';
import '../services/heuristic_service.dart' as heur;
import '../theme/app_theme.dart';
import '../widgets/empty_state.dart';

/// Insights — header gradien, langkah horizontal, konten per fase (mockup).
class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> with SingleTickerProviderStateMixin {
  late TabController _tab;

  static const _stepMeta = [
    (Icons.edit_note_rounded, 'Text Split'),
    (Icons.manage_search_rounded, 'Scoring'),
    (Icons.star_rounded, 'Selection'),
    (Icons.auto_awesome, 'Summ.'),
  ];

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 4, vsync: this);
    _tab.addListener(() {
      if (!_tab.indexIsChanging) setState(() {});
    });
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final analysis = app.lastAnalysis;
    final scheme = Theme.of(context).colorScheme;
    final bg = scheme.brightness == Brightness.light ? const Color(0xFFF8FAFC) : Theme.of(context).scaffoldBackgroundColor;

    if (analysis == null) {
      return Scaffold(
        backgroundColor: bg,
        body: Center(
          child: EmptyState(
            icon: Icons.insights_outlined,
            title: 'No insights yet',
            subtitle: 'Summarize from Home or open an item from History.',
            action: FilledButton.tonal(
              onPressed: () => app.setMainTabIndex(1),
              child: const Text('Open history'),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: brandGradient(),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.gradientEnd.withValues(alpha: 0.22),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 12, 8, 14),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          _RoundIconButton(
                            icon: Icons.home_rounded,
                            onTap: () => app.setMainTabIndex(0),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  'Insights',
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w800,
                                      ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'How your summary was generated',
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: Colors.white.withValues(alpha: 0.9),
                                      ),
                                ),
                              ],
                            ),
                          ),
                          _RoundIconButton(
                            icon: Icons.visibility_outlined,
                            onTap: () {},
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (var i = 0; i < 4; i++) ...[
                              if (i > 0) const SizedBox(width: 8),
                              _StepChip(
                                icon: _stepMeta[i].$1,
                                label: _stepMeta[i].$2,
                                selected: _tab.index == i,
                                onTap: () => _tab.animateTo(i),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tab,
                children: [
                  _SplitStepBody(analysis: analysis, onNext: () => _tab.animateTo(1)),
                  _ScoringRulesAndList(analysis: analysis),
                  _SelectionStepBody(analysis: analysis),
                  _SummaryStepBody(
                    analysis: analysis,
                    onReview: () => _tab.animateTo(0),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.2),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Icon(icon, color: Colors.white, size: 22),
        ),
      ),
    );
  }
}

class _StepChip extends StatelessWidget {
  const _StepChip({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? Colors.white : Colors.white.withValues(alpha: 0.18),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 22,
                color: selected ? AppColors.gradientStart : Colors.white.withValues(alpha: 0.95),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: selected ? AppColors.gradientStart : Colors.white.withValues(alpha: 0.95),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SplitStepBody extends StatelessWidget {
  const _SplitStepBody({required this.analysis, required this.onNext});

  final AnalysisResult analysis;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: scheme.primaryContainer.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.edit_note_rounded, color: scheme.primary, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Step 1: Text Splitting',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  Text(
                    'Breaking text into analyzable units.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: scheme.primaryContainer.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: scheme.primary.withValues(alpha: 0.35)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline_rounded, color: scheme.primary, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'How text splitting works: the algorithm finds sentence boundaries using punctuation followed by spaces or line breaks.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.45),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...analysis.sentences.map((s) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.4)),
                boxShadow: [
                  BoxShadow(color: scheme.shadow.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2)),
                ],
              ),
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${s.index}',
                      style: TextStyle(fontWeight: FontWeight.w800, color: scheme.primary),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.text, style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4)),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            Text(
                              '${s.wordCount} words',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xFFD1FAE5),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                s.positionTag,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF047857),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _MiniStatTile(
                value: '${analysis.sentenceCountOriginal}',
                label: 'Total Sentences',
                bg: scheme.primaryContainer.withValues(alpha: 0.35),
                valueColor: scheme.primary,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _MiniStatTile(
                value: '${analysis.wordCountOriginal}',
                label: 'Total Words',
                bg: const Color(0xFFF3E8FF),
                valueColor: AppColors.gradientEnd,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GradientPrimaryButtonLite(
          label: 'Next: Sentence Scoring',
          onPressed: onNext,
        ),
      ],
    );
  }
}

class _MiniStatTile extends StatelessWidget {
  const _MiniStatTile({
    required this.value,
    required this.label,
    required this.bg,
    required this.valueColor,
  });

  final String value;
  final String label;
  final Color bg;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: valueColor)),
          const SizedBox(height: 4),
          Text(label, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}

class _ScoringRulesAndList extends StatelessWidget {
  const _ScoringRulesAndList({required this.analysis});

  final AnalysisResult analysis;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final rules = [
      ('Word Frequency Analysis', '${(heur.wFreq * 100).round()}%', Icons.abc_rounded, scheme.primary, 'Important terms that appear often get a higher score.', 'e.g. “algorithm” in a tech article.'),
      ('Position Weighting', '${(heur.wPos * 100).round()}%', Icons.push_pin_outlined, Colors.pink, 'Opening and closing sentences are often more informative.', 'Introductions and conclusions.'),
      ('Length balance', '${(heur.wLen * 100).round()}%', Icons.straighten, Colors.orange, 'Very short or very long sentences are weighted differently.', 'Ideal length around 10–18 words.'),
      ('Numbers & entities', '${(heur.wNum * 100).round()}%', Icons.tag, Colors.teal, 'Sentences with data points may carry more factual weight.', 'Percentages, dates, amounts.'),
    ];

    final sorted = [...analysis.sentences]..sort((a, b) => b.score.compareTo(a.score));

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [AppColors.gradientEnd.withValues(alpha: 0.8), AppColors.gradientStart]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.manage_search_rounded, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '📊 Heuristic Scoring Rules',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  Text(
                    'Tap any sentence to see detailed breakdown',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        for (final r in rules) ...[
          _RuleCard(title: r.$1, percent: r.$2, icon: r.$3, iconColor: r.$4, body: r.$5, example: r.$6),
          const SizedBox(height: 10),
        ],
        Text(
          'Sentence scores',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        for (final s in sorted.take(12))
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.4)),
                boxShadow: [
                  BoxShadow(color: scheme.shadow.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          gradient: brandGradient(),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '${s.index}',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${s.score.toStringAsFixed(1)}',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.gradientEnd,
                        ),
                      ),
                      Text(
                        ' / 100',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(s.text, style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.35)),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: (s.score / 100).clamp(0.0, 1.0),
                      minHeight: 6,
                      backgroundColor: scheme.surfaceContainerHighest,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        s.score >= 80 ? const Color(0xFF22C55E) : AppColors.gradientStart,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _RuleCard extends StatelessWidget {
  const _RuleCard({
    required this.title,
    required this.percent,
    required this.icon,
    required this.iconColor,
    required this.body,
    required this.example,
  });

  final String title;
  final String percent;
  final IconData icon;
  final Color iconColor;
  final String body;
  final String example;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(title, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
              ),
              Text(percent, style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.gradientEnd)),
            ],
          ),
          const SizedBox(height: 8),
          Text(body, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant, height: 1.4)),
          const SizedBox(height: 6),
          Text('Example: $example', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic)),
        ],
      ),
    );
  }
}

class _SelectionStepBody extends StatelessWidget {
  const _SelectionStepBody({required this.analysis});

  final AnalysisResult analysis;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final selected = analysis.selectedIndices.toSet();
    final nSel = analysis.selectedIndices.length;
    final nOut = analysis.sentences.length - nSel;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFFCE7F3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.star_rounded, color: Color(0xFFE11D48), size: 26),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Step 3: Top Sentence Selection',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  Text(
                    'Filtering highest-scoring sentences',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFCE7F3).withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFF472B6).withValues(alpha: 0.6)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.filter_alt_rounded, color: Color(0xFFDB2777)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Selection Threshold: ${analysis.threshold.toStringAsFixed(1)} points',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFFBE185D),
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Sentences meeting the threshold are favored for the final summary while keeping readability.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.4),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _MiniStatTile(
                value: '$nSel',
                label: '✓ Selected',
                bg: const Color(0xFFD1FAE5),
                valueColor: const Color(0xFF047857),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _MiniStatTile(
                value: '$nOut',
                label: '✕ Filtered Out',
                bg: scheme.surfaceContainerHighest.withValues(alpha: 0.6),
                valueColor: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        ...analysis.sentences.where((s) => selected.contains(s.index - 1)).take(5).map((s) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFF472B6).withValues(alpha: 0.65)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.check_circle, color: scheme.primary, size: 22),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF08A),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.star, size: 14, color: Color(0xFFCA8A04)),
                            SizedBox(width: 4),
                            Text('Selected', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Text(
                        s.score.toStringAsFixed(1),
                        style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFFE11D48), fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(s.text, style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.35)),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _SummaryStepBody extends StatelessWidget {
  const _SummaryStepBody({required this.analysis, required this.onReview});

  final AnalysisResult analysis;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tail = analysis.summaryText.length > 220
        ? '${analysis.summaryText.substring(0, 220)}…'
        : analysis.summaryText;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [AppColors.gradientEnd, AppColors.gradientStart]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.auto_awesome, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Step 4: Final Summary',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  Text(
                    'Combined result from selected sentences',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: scheme.primaryContainer.withValues(alpha: 0.22),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: scheme.primary.withValues(alpha: 0.45)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.check_circle, color: Color(0xFF16A34A), size: 22),
                  const SizedBox(width: 8),
                  Text(
                    'Generated Summary',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SelectableText(
                analysis.summaryText,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.45),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: scheme.primaryContainer.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            tail,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant, height: 1.4),
          ),
        ),
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.45,
          children: [
            _StatGridCell(
              value: '${analysis.wordCountOriginal} → ${analysis.wordCountSummary}',
              label: 'Word Count',
              bg: scheme.primaryContainer.withValues(alpha: 0.35),
              valueColor: scheme.primary,
            ),
            _StatGridCell(
              value: '${analysis.sentenceCountOriginal} → ${analysis.sentenceCountSummary}',
              label: 'Sentences',
              bg: const Color(0xFFF3E8FF),
              valueColor: AppColors.gradientEnd,
            ),
            _StatGridCell(
              value: '${analysis.compressionPct}%',
              label: 'Compression',
              bg: const Color(0xFFD1FAE5),
              valueColor: const Color(0xFF047857),
            ),
            _StatGridCell(
              value: '${analysis.accuracyEstimate}%',
              label: 'Accuracy',
              bg: const Color(0xFFFFEDD5),
              valueColor: const Color(0xFFC2410C),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF16A34A),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.auto_awesome, color: Colors.white, size: 22),
                  SizedBox(width: 8),
                  Text(
                    'Summary Complete!',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Your text was summarized using heuristic analysis. ${analysis.selectedIndices.length} sentences were emphasized out of ${analysis.sentenceCountOriginal} total, reducing length by ${analysis.compressionPct}% while keeping key ideas.',
                style: const TextStyle(color: Colors.white, height: 1.45, fontSize: 13),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: onReview,
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          child: const Text('Review Process Again'),
        ),
      ],
    );
  }
}

class _StatGridCell extends StatelessWidget {
  const _StatGridCell({
    required this.value,
    required this.label,
    required this.bg,
    required this.valueColor,
  });

  final String value;
  final String label;
  final Color bg;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: valueColor),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

/// Tombol gradien ringkas (tanpa dependensi widget gradient utama).
class GradientPrimaryButtonLite extends StatelessWidget {
  const GradientPrimaryButtonLite({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: primaryGradientDecoration(radius: 14),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.chevron_right_rounded, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
