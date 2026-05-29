import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/analysis_models.dart';
import '../providers/app_state.dart';
import '../services/heuristic_service.dart';
import '../theme/app_theme.dart';

/// Alur analisis seperti mockup: 4 langkah + bilah kemajuan bawah.
class ProcessingScreen extends StatefulWidget {
  const ProcessingScreen({super.key});

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> with TickerProviderStateMixin {
  late AnimationController _pulse;
  late AnimationController _miniProgress;

  /// Empat langkah: split, score, select, generate.
  final List<bool> _stepDone = [false, false, false, false];
  int _activeIndex = 0;
  double _overallProgress = 0.12;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100))..repeat();
    _miniProgress = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..repeat();
    WidgetsBinding.instance.addPostFrameCallback((_) => _executePipeline());
  }

  @override
  void dispose() {
    _pulse.dispose();
    _miniProgress.dispose();
    super.dispose();
  }

  String _localizedError(AppLocalizations loc, Object e) {
    if (e is StateError && e.message == 'gemini_api_missing') {
      return loc.geminiApiMissing;
    }
    final s = e.toString();
    if (s.contains('Gemini:') || s.contains('gemini')) {
      return loc.geminiApiFailed;
    }
    return loc.summarizeFailed;
  }

  Future<void> _executePipeline() async {
    final app = context.read<AppState>();
    final text = app.pendingInputText?.trim();
    if (text == null || text.isEmpty) {
      if (mounted) Navigator.of(context).pop();
      return;
    }

    final heuristicOnly = app.pendingHeuristic;

    try {
      // Tampilan awal seperti mockup: 2 langkah selesai, langkah 3 sedang diproses
      await Future.delayed(const Duration(milliseconds: 280));
      if (!mounted) return;
      setState(() {
        _stepDone[0] = true;
        _stepDone[1] = true;
        _stepDone[2] = false;
        _stepDone[3] = false;
        _activeIndex = 2;
        _overallProgress = 0.52;
      });

      await Future.delayed(const Duration(milliseconds: 320));
      if (!mounted) return;

      final base = runHeuristicAnalysis(text);
      late final AnalysisResult analysis;

      if (heuristicOnly) {
        analysis = base;
        setState(() {
          _stepDone[2] = true;
          _activeIndex = 3;
          _overallProgress = 0.78;
        });
        await Future.delayed(const Duration(milliseconds: 360));
        if (!mounted) return;
        setState(() {
          _stepDone[3] = true;
          _activeIndex = -1;
          _overallProgress = 1;
        });
      } else {
        setState(() {
          _stepDone[2] = true;
          _activeIndex = 3;
          _overallProgress = 0.72;
        });
        final summary = await app.summarizeWithSystemGemini(text);
        analysis = mergeAnalysisWithSummary(base, summary, false);
        if (!mounted) return;
        setState(() {
          _stepDone[3] = true;
          _activeIndex = -1;
          _overallProgress = 1;
        });
      }

      await Future.delayed(const Duration(milliseconds: 420));
      if (!mounted) return;

      final loc = AppLocalizations.of(context)!;
      await app.finalizeSummarize(
        originalText: text,
        analysis: analysis,
        defaultEntryTitle: loc.defaultDocumentTitle,
      );

      if (!mounted) return;
      await Navigator.of(context).pushReplacementNamed('/result');
    } catch (e) {
      if (!mounted) return;
      setState(() => _failed = true);
      final locErr = AppLocalizations.of(context)!;
      final message = _localizedError(locErr, e);
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          icon: Icon(Icons.error_outline, color: Theme.of(context).colorScheme.error),
          title: Text(locErr.couldNotSummarize),
          content: SingleChildScrollView(child: Text(message)),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(locErr.close)),
          ],
        ),
      );
      if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final steps = [loc.stepSplit, loc.stepScore, loc.stepSelect, loc.stepGenerate];
    final scheme = Theme.of(context).colorScheme;
    final bg = scheme.brightness == Brightness.light ? const Color(0xFFF8FAFC) : Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            children: [
              const SizedBox(height: 8),
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: brandGradient(),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.gradientEnd.withValues(alpha: 0.28),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(Icons.psychology_rounded, color: Colors.white, size: 44),
              ),
              const SizedBox(height: 22),
              Text(
                loc.analyzingTitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: scheme.onSurface,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                loc.analyzingSubtitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.4,
                    ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.separated(
                  itemCount: steps.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, i) {
                    final done = _stepDone[i];
                    final active = i == _activeIndex && !done && !_failed;
                    final pending = !done && !active;
                    return _ProcessStepCard(
                      label: steps[i],
                      doneLabel: loc.done,
                      processingLabel: loc.processing,
                      done: done,
                      active: active,
                      pending: pending,
                      pulse: _pulse,
                      miniProgress: _miniProgress,
                      showMiniBar: active && i == 2,
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    loc.progress,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Text(
                    '${(_overallProgress * 100).round()}%',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: _overallProgress.clamp(0.0, 1.0),
                  minHeight: 8,
                  backgroundColor: scheme.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.gradientStart),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProcessStepCard extends StatelessWidget {
  const _ProcessStepCard({
    required this.label,
    required this.doneLabel,
    required this.processingLabel,
    required this.done,
    required this.active,
    required this.pending,
    required this.pulse,
    required this.miniProgress,
    required this.showMiniBar,
  });

  final String label;
  final String doneLabel;
  final String processingLabel;
  final bool done;
  final bool active;
  final bool pending;
  final AnimationController pulse;
  final AnimationController miniProgress;
  final bool showMiniBar;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final border = active
        ? Border.all(color: scheme.primary.withValues(alpha: 0.55), width: 1.5)
        : Border.all(color: scheme.outlineVariant.withValues(alpha: 0.35));

    return AnimatedOpacity(
      opacity: pending ? 0.42 : 1,
      duration: const Duration(milliseconds: 280),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: border,
          boxShadow: [
            BoxShadow(
              color: scheme.shadow.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                _LeadingIcon(done: done, active: active, pulse: pulse),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: pending ? scheme.onSurfaceVariant : const Color(0xFF334155),
                        ),
                  ),
                ),
                if (done)
                  Text(
                    doneLabel,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: const Color(0xFF059669),
                          fontWeight: FontWeight.w700,
                        ),
                  )
                else if (active)
                  Text(
                    processingLabel,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                  )
                else
                  const SizedBox(width: 48),
              ],
            ),
            if (showMiniBar) ...[
              const SizedBox(height: 10),
              AnimatedBuilder(
                animation: miniProgress,
                builder: (context, _) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 0.35 + miniProgress.value * 0.45,
                      minHeight: 4,
                      backgroundColor: scheme.surfaceContainerHighest,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.gradientEnd),
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _LeadingIcon extends StatelessWidget {
  const _LeadingIcon({
    required this.done,
    required this.active,
    required this.pulse,
  });

  final bool done;
  final bool active;
  final AnimationController pulse;

  @override
  Widget build(BuildContext context) {
    if (done) {
      return Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFFD1FAE5),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Icon(Icons.check_rounded, color: Color(0xFF047857), size: 22),
      );
    }
    if (active) {
      return AnimatedBuilder(
        animation: pulse,
        builder: (context, child) {
          return Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.lerp(AppColors.gradientStart, AppColors.gradientEnd, pulse.value)!,
                  Color.lerp(AppColors.gradientEnd, AppColors.gradientStart, pulse.value)!,
                ],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(
              child: SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              ),
            ),
          );
        },
      );
    }
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFFFFEDD5).withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(Icons.auto_awesome, color: Colors.orange.shade300, size: 20),
    );
  }
}
