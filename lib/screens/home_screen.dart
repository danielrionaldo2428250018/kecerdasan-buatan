import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/app_state.dart';
import '../services/text_utils.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_primary_button.dart';

/// Home screen aligned with product mockup (gradient header, cards, counters, heuristic toggle).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = TextEditingController();
  /// Sesuai mockup: Heuristic Mode default ON (ringkasan heuristik tanpa API).
  bool _heuristicOnly = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool _canSummarize(AppState app) {
    final text = _controller.text.trim();
    if (text.length < 12) return false;
    if (_heuristicOnly) return true;
    return app.systemGeminiConfigured;
  }

  void _startSummarize() {
    final loc = AppLocalizations.of(context)!;
    final app = context.read<AppState>();
    final text = _controller.text.trim();
    if (text.length < 12) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(loc.minTextError)),
      );
      return;
    }
    if (!_heuristicOnly && !app.systemGeminiConfigured) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(loc.apiKeyError)),
      );
      return;
    }

    app.queueSummarize(text, _heuristicOnly);
    Navigator.of(context).pushNamed('/processing');
  }

  BoxDecoration _floatingCardDecoration(ColorScheme scheme) {
    return BoxDecoration(
      color: scheme.surface,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: scheme.shadow.withValues(alpha: 0.08),
          blurRadius: 20,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final loc = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final raw = _controller.text;
    final chars = raw.length;
    final words = countWords(raw);

    return Scaffold(
      backgroundColor: scheme.brightness == Brightness.light
          ? const Color(0xFFF8FAFC)
          : Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
          children: [
            // Header — gradien biru–ungu, ikon otak, judul putih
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
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.psychology_rounded, color: Colors.white, size: 36),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            loc.appTitle,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.5,
                                ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            loc.appSubtitle,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.92),
                                  height: 1.35,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            // How it works
            Container(
              decoration: _floatingCardDecoration(scheme),
              padding: const EdgeInsets.all(18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline_rounded, color: scheme.primary, size: 26),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          loc.howItWorksTitle,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          loc.howItWorksBody,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                                height: 1.45,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            // Input Text
            Container(
              decoration: _floatingCardDecoration(scheme),
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.description_outlined, color: scheme.primary, size: 24),
                      const SizedBox(width: 10),
                      Text(
                        loc.inputTextTitle,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _controller,
                    maxLines: 10,
                    minLines: 6,
                    style: Theme.of(context).textTheme.bodyMedium,
                    decoration: InputDecoration(
                      hintText: loc.inputHint,
                      hintStyle: TextStyle(
                        color: scheme.onSurfaceVariant.withValues(alpha: 0.75),
                        height: 1.4,
                        fontSize: 14,
                      ),
                      filled: true,
                      fillColor: scheme.surfaceContainerHighest.withValues(alpha: 0.45),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: scheme.primary.withValues(alpha: 0.5)),
                      ),
                      contentPadding: const EdgeInsets.all(14),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        loc.charactersCount(chars),
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                      Text(
                        loc.wordsCount(words),
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            // Heuristic Mode
            Container(
              decoration: _floatingCardDecoration(scheme),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Icon(Icons.auto_awesome, color: AppColors.gradientEnd, size: 26),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          loc.heuristicModeTitle,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          loc.heuristicModeSubtitle,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                  Switch.adaptive(
                    value: _heuristicOnly,
                    onChanged: (v) => setState(() => _heuristicOnly = v),
                    activeTrackColor: AppColors.gradientEnd.withValues(alpha: 0.45),
                    activeThumbColor: AppColors.gradientEnd,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            GradientPrimaryButton(
              label: loc.summarizeButton,
              icon: Icons.auto_fix_high_rounded,
              enabled: _canSummarize(app),
              onPressed: _canSummarize(app) ? _startSummarize : null,
            ),
            if (!app.systemGeminiConfigured && !_heuristicOnly)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  loc.aiKeyHint,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: scheme.error,
                      ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
