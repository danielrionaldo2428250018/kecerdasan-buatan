import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/app_bottom_navigation.dart';
import '../widgets/empty_state.dart';
import '../widgets/gradient_primary_button.dart';

/// Layar hasil mengikuti mockup: header gradien, badge sukses, kartu ringkasan, metrik, Copy/Share, Insights, Re-summarize, bottom nav.
class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  Future<void> _copySummary(BuildContext context, String summary) async {
    await Clipboard.setData(ClipboardData(text: summary));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Copied to clipboard.')),
      );
    }
  }

  Future<void> _shareSummary(BuildContext context, String summary) async {
    try {
      await Share.share(summary, subject: 'Summary — Auto Summary');
    } catch (_) {
      await _copySummary(context, summary);
    }
  }

  void _popHomeThenTab(BuildContext context, int tabIndex) {
    final app = context.read<AppState>();
    Navigator.of(context).popUntil((r) => r.isFirst);
    app.setMainTabIndex(tabIndex);
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final analysis = app.lastAnalysis;
    final scheme = Theme.of(context).colorScheme;
    final navIndex = app.mainTabIndex.clamp(0, 3);

    if (analysis == null) {
      return Scaffold(
        body: Column(
          children: [
            Expanded(
              child: EmptyState(
                icon: Icons.summarize_outlined,
                title: 'No summary yet',
                subtitle: 'Start from Home to create a new summary.',
                action: FilledButton(
                  onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
                  child: const Text('Go to Home'),
                ),
              ),
            ),
            AppBottomNavigation(
              selectedIndex: navIndex,
              onDestinationSelected: (i) => _popHomeThenTab(context, i),
            ),
          ],
        ),
      );
    }

    final summary = analysis.summaryText;
    final subtitle = analysis.heuristicMode
        ? 'Generated using heuristic analysis'
        : 'Generated using AI and heuristic analysis';
    final badgeLabel = analysis.heuristicMode ? 'Heuristic' : 'AI Generated';
    final accuracy = analysis.accuracyEstimate.clamp(0, 100);
    final words = analysis.wordCountSummary;
    final sentences = analysis.sentenceCountSummary;

    return Scaffold(
      backgroundColor: scheme.brightness == Brightness.light
          ? const Color(0xFFF8FAFC)
          : Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Header
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: brandGradient(),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.gradientEnd.withValues(alpha: 0.28),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
                        child: Column(
                          children: [
                            Text(
                              'Summary Result',
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.3,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              subtitle,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.white.withValues(alpha: 0.92),
                                    height: 1.35,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Success pill
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD1FAE5),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.check_circle_rounded, color: Colors.green.shade700, size: 18),
                            const SizedBox(width: 8),
                            Text(
                              'Summary Generated Successfully',
                              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                    color: const Color(0xFF065F46),
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    // Main card
                    Container(
                      decoration: BoxDecoration(
                        color: scheme.surface,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: scheme.shadow.withValues(alpha: 0.08),
                            blurRadius: 20,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  'Summary Text',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w800,
                                      ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: scheme.primaryContainer.withValues(alpha: 0.45),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: BoxDecoration(
                                        color: scheme.primary,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      badgeLabel,
                                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: scheme.primary,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: scheme.brightness == Brightness.light
                                  ? const Color(0xFFF3E8FF)
                                  : scheme.surfaceContainerHighest.withValues(alpha: 0.5),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: scheme.outlineVariant.withValues(alpha: 0.35),
                              ),
                            ),
                            child: SelectableText(
                              summary,
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    height: 1.45,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Divider(color: scheme.outlineVariant.withValues(alpha: 0.5)),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _MetricColumn(
                                  value: '$words',
                                  label: 'Words',
                                  valueColor: scheme.onSurface,
                                ),
                              ),
                              Expanded(
                                child: _MetricColumn(
                                  value: '$sentences',
                                  label: sentences == 1 ? 'Sentence' : 'Sentences',
                                  valueColor: scheme.onSurface,
                                ),
                              ),
                              Expanded(
                                child: _MetricColumn(
                                  value: '$accuracy%',
                                  label: 'Accuracy',
                                  valueColor: const Color(0xFF059669),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _copySummary(context, summary),
                            icon: const Icon(Icons.copy_rounded, size: 20),
                            label: const Text('Copy'),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _shareSummary(context, summary),
                            icon: const Icon(Icons.share_rounded, size: 20),
                            label: const Text('Share'),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    GradientPrimaryButton(
                      label: 'View Detailed Insights',
                      icon: Icons.insights_rounded,
                      onPressed: () => _popHomeThenTab(context, 2),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.tonalIcon(
                        onPressed: () => _popHomeThenTab(context, 0),
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Re-summarize'),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            AppBottomNavigation(
              selectedIndex: navIndex,
              onDestinationSelected: (i) => _popHomeThenTab(context, i),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricColumn extends StatelessWidget {
  const _MetricColumn({
    required this.value,
    required this.label,
    required this.valueColor,
  });

  final String value;
  final String label;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: valueColor,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}
