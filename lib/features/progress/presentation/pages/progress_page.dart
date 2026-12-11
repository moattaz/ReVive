import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/models/risk_level.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/mini_line_chart.dart';
import '../../../../core/widgets/pill_tabs.dart';
import '../../../assessment/presentation/providers/assessment_provider.dart';
import '../providers/progress_provider.dart';
import '../widgets/history_cards.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(title: 'Progress'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: PillTabs(
              labels: const ['Assessments', 'Check-ins'],
              index: _tab,
              onChanged: (i) => setState(() => _tab = i),
            ),
          ),
          Expanded(child: _tab == 0 ? const _AssessmentsTab() : const _LogsTab()),
        ],
      ),
    );
  }
}

class _LoadMore extends StatelessWidget {
  final bool visible;
  final bool loading;
  final VoidCallback onTap;
  const _LoadMore({required this.visible, required this.loading, required this.onTap});

  @override
  Widget build(BuildContext context) {
    if (!visible) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 8),
      child: Center(
        child: loading
            ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2))
            : OutlinedButton(onPressed: onTap, child: const Text('Load more')),
      ),
    );
  }
}

class _AssessmentsTab extends ConsumerWidget {
  const _AssessmentsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    ref.listen(assessmentResultProvider, (_, __) => ref.invalidate(assessmentHistoryProvider));
    final async = ref.watch(assessmentHistoryProvider);

    return async.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(assessmentHistoryProvider)),
      data: (s) {
        if (s.items.isEmpty) {
          return EmptyState(
            icon: Icons.insights_outlined,
            title: 'No assessments yet',
            message: 'Your assessment history will appear here.',
            actionLabel: 'Start Assessment',
            onAction: () => context.push(Routes.assessmentStep1),
          );
        }
        final recent = s.items.take(12).toList().reversed.toList(); // oldest → newest
        final values = recent.map((a) => (a.riskLevel.index + 1).toDouble()).toList();

        return RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(assessmentHistoryProvider);
            await ref.read(assessmentHistoryProvider.future);
          },
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
            children: [
              AppCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('RISK OVER TIME',
                        style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.55)),
                    const SizedBox(height: 12),
                    MiniLineChart(
                      values: values,
                      minY: 0.5,
                      maxY: 3.5,
                      ticks: {
                        for (final l in RiskLevel.values) (l.index + 1).toDouble(): l.label,
                      },
                    ),
                    const SizedBox(height: 4),
                    Text('Last ${recent.length} assessments, oldest to newest',
                        style: AppText.body(11, c.hint, w: FontWeight.w500, ls: 0.33)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              for (final a in s.items) ...[
                AssessmentHistoryCard(a: a),
                const SizedBox(height: 12),
              ],
              _LoadMore(
                visible: s.hasMore,
                loading: s.loadingMore,
                onTap: () => ref.read(assessmentHistoryProvider.notifier).loadMore(),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text('Screening tool only, not a medical diagnosis.',
                    style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33)),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _LogsTab extends ConsumerWidget {
  const _LogsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final async = ref.watch(logHistoryProvider);

    return async.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => ErrorView(error: e, onRetry: () => ref.invalidate(logHistoryProvider)),
      data: (s) {
        if (s.items.isEmpty) {
          return EmptyState(
            icon: Icons.edit_note,
            title: 'No check-ins yet',
            message: 'Your daily check-ins will appear here.',
            actionLabel: 'Do a check-in',
            onAction: () => context.push(Routes.checkIn),
          );
        }
        final recent = s.items.take(14).toList().reversed.toList();

        return RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(logHistoryProvider);
            await ref.read(logHistoryProvider.future);
          },
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
            children: [
              AppCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('STRESS LEVEL',
                        style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.55)),
                    const SizedBox(height: 12),
                    MiniLineChart(
                      values: recent.map((l) => l.entry.stressLevel).toList(),
                      minY: 0,
                      maxY: 10,
                      ticks:  <double, String>{0: '0', 5: '5', 10: '10'},                    ),
                    const SizedBox(height: 4),
                    Text('Last ${recent.length} check-ins, oldest to newest',
                        style: AppText.body(11, c.hint, w: FontWeight.w500, ls: 0.33)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              for (final l in s.items) ...[
                LogHistoryCard(log: l),
                const SizedBox(height: 12),
              ],
              _LoadMore(
                visible: s.hasMore,
                loading: s.loadingMore,
                onTap: () => ref.read(logHistoryProvider.notifier).loadMore(),
              ),
            ],
          ),
        );
      },
    );
  }
}