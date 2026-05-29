import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/app_card.dart';
import '../widgets/language_settings_section.dart';
import '../widgets/section_header.dart';
import '../l10n/app_localizations.dart';

/// Profil tanpa input API key — Gemini hanya dari build (assets/.env / dart-define).
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _version = '';

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) setState(() => _version = '${info.version} (${info.buildNumber})');
  }

  Future<void> _confirmClear(BuildContext context, AppState app) async {
    final loc = AppLocalizations.of(context)!;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(loc.clearHistoryTitle),
        content: Text(loc.clearHistoryBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(loc.cancel)),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(loc.delete),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      await app.clearHistoryAndKeys();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(loc.historyCleared)),
        );
      }
    }
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final loc = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final geminiReady = app.systemGeminiConfigured;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: Text(loc.profileTitle),
            flexibleSpace: FlexibleSpaceBar(
              background: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      scheme.primary.withValues(alpha: 0.12),
                      Theme.of(context).scaffoldBackgroundColor,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.xl),
            sliver: SliverList.list(
              children: [
                AppCard(
                  color: geminiReady
                      ? scheme.primaryContainer.withValues(alpha: 0.25)
                      : scheme.errorContainer.withValues(alpha: 0.22),
                  child: Row(
                    children: [
                      Icon(
                        geminiReady ? Icons.verified_rounded : Icons.warning_amber_rounded,
                        color: geminiReady ? scheme.primary : scheme.error,
                        size: 32,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              geminiReady ? loc.aiReady : loc.aiNotInBuild,
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              geminiReady ? loc.aiReadyBody : loc.aiNotBody,
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                    height: 1.35,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                const LanguageSettingsSection(),
                const SizedBox(height: AppSpacing.lg),
                SectionHeader(
                  title: loc.appearanceSection,
                  uppercase: false,
                ),
                const SizedBox(height: AppSpacing.md),
                AppCard(
                  child: Column(
                    children: [
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        secondary: Icon(Icons.dark_mode_outlined, color: scheme.primary),
                        title: Text(loc.darkMode),
                        value: app.darkMode,
                        onChanged: (v) => app.setDarkMode(v),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                SectionHeader(title: loc.aboutSection, uppercase: false),
                const SizedBox(height: AppSpacing.md),
                AppCard(
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(Icons.privacy_tip_outlined, color: scheme.primary),
                        title: Text(loc.privacy),
                        subtitle: Text(loc.privacyBody),
                        onTap: () => _openUrl('https://policies.google.com/privacy'),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(Icons.help_outline_rounded, color: scheme.primary),
                        title: Text(loc.help),
                        subtitle: Text(loc.helpBody),
                        onTap: () {},
                      ),
                      const Divider(height: 1),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(Icons.info_outline_rounded, color: scheme.primary),
                        title: Text(loc.version),
                        subtitle: Text(_version.isEmpty ? loc.appTitle : _version),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: scheme.error,
                    side: BorderSide(color: scheme.error.withValues(alpha: 0.45)),
                  ),
                  onPressed: () => _confirmClear(context, app),
                  icon: const Icon(Icons.delete_sweep_outlined),
                  label: Text(loc.clearHistory),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
