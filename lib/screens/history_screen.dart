import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/analysis_models.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state.dart';

/// Summary History — header gradien, pencarian, statistik, daftar kartu.
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<HistoryEntry> _filtered(List<HistoryEntry> all, String q) {
    final t = q.trim().toLowerCase();
    if (t.isEmpty) return all;
    return all
        .where(
          (e) =>
              e.title.toLowerCase().contains(t) ||
              e.preview.toLowerCase().contains(t),
        )
        .toList();
  }

  Future<void> _confirmDelete(BuildContext context, HistoryEntry e) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete entry?'),
        content: Text(e.title),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Delete')),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      await context.read<AppState>().deleteHistory(e.id);
    }
  }

  void _openEntry(BuildContext context, HistoryEntry e) {
    context.read<AppState>().restoreFromHistory(e);
    Navigator.of(context).pushNamed('/result');
  }

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  String _formatDateTime(String iso) {
    final d = DateTime.tryParse(iso);
    if (d == null) return '';
    final h = d.hour > 12 ? d.hour - 12 : (d.hour == 0 ? 12 : d.hour);
    final am = d.hour >= 12 ? 'PM' : 'AM';
    final mm = d.minute.toString().padLeft(2, '0');
    return '${_months[d.month - 1]} ${d.day}, ${d.year} $h:$mm $am';
  }

  int _countThisWeek(List<HistoryEntry> list) {
    final cutoff = DateTime.now().subtract(const Duration(days: 7));
    return list.where((e) {
      final d = DateTime.tryParse(e.createdAt);
      return d != null && !d.isBefore(cutoff);
    }).length;
  }

  int _countThisMonth(List<HistoryEntry> list) {
    final now = DateTime.now();
    return list.where((e) {
      final d = DateTime.tryParse(e.createdAt);
      return d != null && d.year == now.year && d.month == now.month;
    }).length;
  }

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    final entries = _filtered(app.history, _search.text);
    final scheme = Theme.of(context).colorScheme;
    final all = app.history;
    final total = all.length;
    final week = _countThisWeek(all);
    final month = _countThisMonth(all);

    return Scaffold(
      backgroundColor: scheme.brightness == Brightness.light
          ? const Color(0xFFF8FAFC)
          : Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: brandGradient(),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.gradientEnd.withValues(alpha: 0.25),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
                  child: Column(
                    children: [
                      Text(
                        'Summary History',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Your previous summaries and analyses',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.92),
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _search,
                decoration: InputDecoration(
                  hintText: 'Search your summaries...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  filled: true,
                  fillColor: scheme.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.5)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.45)),
                  ),
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(child: _StatMiniCard(value: '$total', label: 'Total', valueColor: scheme.onSurface)),
                  const SizedBox(width: 10),
                  Expanded(child: _StatMiniCard(value: '$week', label: 'This Week', valueColor: scheme.primary)),
                  const SizedBox(width: 10),
                  Expanded(child: _StatMiniCard(value: '$month', label: 'This Month', valueColor: AppColors.gradientEnd)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: entries.isEmpty
                  ? EmptyState(
                      icon: all.isEmpty ? Icons.history_edu_outlined : Icons.search_off_rounded,
                      title: all.isEmpty ? 'No summaries yet' : 'No matches',
                      subtitle: all.isEmpty
                          ? 'Summaries you create will appear here.'
                          : 'Try a different search.',
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                      itemCount: entries.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (ctx, i) {
                        final e = entries[i];
                        return _HistoryListCard(
                          entry: e,
                          formattedDate: _formatDateTime(e.createdAt),
                          onTap: () => _openEntry(context, e),
                          onDelete: () => _confirmDelete(context, e),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatMiniCard extends StatelessWidget {
  const _StatMiniCard({
    required this.value,
    required this.label,
    required this.valueColor,
  });

  final String value;
  final String label;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.4)),
        boxShadow: [
          BoxShadow(
            color: scheme.shadow.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: valueColor,
                ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}

class _HistoryListCard extends StatelessWidget {
  const _HistoryListCard({
    required this.entry,
    required this.formattedDate,
    required this.onTap,
    required this.onDelete,
  });

  final HistoryEntry entry;
  final String formattedDate;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surface,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.description_outlined, color: scheme.primary, size: 22),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      entry.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                    icon: Icon(Icons.delete_outline_rounded, color: scheme.error, size: 22),
                    onPressed: onDelete,
                  ),
                ],
              ),
              if (formattedDate.isNotEmpty) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.calendar_today_outlined, size: 14, color: scheme.onSurfaceVariant),
                    const SizedBox(width: 6),
                    Text(
                      formattedDate,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 8),
              Text(
                entry.preview,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: const Color(0xFF475569),
                      height: 1.35,
                    ),
              ),
              const SizedBox(height: 10),
              Divider(height: 1, color: scheme.outlineVariant.withValues(alpha: 0.45)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.trending_up_rounded, size: 18, color: scheme.primary),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '${entry.wordsBefore} — ${entry.wordsAfter} words',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                  Text(
                    '${entry.reductionPct}% reduced',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: const Color(0xFF059669),
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
