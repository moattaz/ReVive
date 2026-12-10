import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/pill_tabs.dart';
import '../providers/progress_provider.dart';
import '../widgets/progress_cards.dart';

class ProgressPage extends ConsumerWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final dark = context.isDark;
    final async = ref.watch(progressProvider);
    final range = ref.watch(progressRangeProvider);

    return Scaffold(
      appBar: AppTopBar(
        title: 'Trends & History',
        showBack: true,
        showAlerts: false,
        extraActions: [
          IconButton(
            onPressed: () => context.push(Routes.checkIn),
            icon: Icon(Icons.edit_note, size: 22, color: c.textPrimary),
          ),
        ],
      ),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => const Center(child: Text('Something went wrong')),
        data: (d) => SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Trends & History',
                      style: AppText.heading(20, c.textPrimary, ls: -0.2, h: 28 / 20)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                    decoration: BoxDecoration(
                      color: dark ? c.chipBg : const Color(0xFFDAE2FF),
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                              color: dark ? const Color(0xFFFDF1CC) : c.secondary, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 4),
                        Text('Synchronized',
                            style: AppText.body(11, dark ? const Color(0xFFFDF1CC) : const Color(0xFF001946),
                                w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text('Longitudinal cognitive load and burnout trajectory',
                  style: AppText.body(14, c.textSecondary, h: 20 / 14)),
              const SizedBox(height: 24),
              PillTabs(
                labels: const ['7 Days', '14 Days', '30 Days', 'Semester'],
                index: range,
                onChanged: ref.read(progressRangeProvider.notifier).set,
              ),
              const SizedBox(height: 24),
              TrajectoryCard(d: d),
              const SizedBox(height: 24),
              BalanceCard(d: d),
              const SizedBox(height: 16),
              AdherenceCard(d: d),
              const SizedBox(height: 16),
              MilestonesCard(items: d.milestones),
              const SizedBox(height: 32),
              GestureDetector(
                onTap: () {}, // TODO: export PDF report
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: dark ? c.surface : c.surfaceVariant,
                    borderRadius: BorderRadius.circular(9999),
                    border: dark ? Border.all(color: c.border) : null,
                    boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 1)],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.picture_as_pdf_outlined, size: 17, color: c.textPrimary),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text('Export PDF Report for Counselor / Advisor',
                            overflow: TextOverflow.ellipsis,
                            style: AppText.body(14, c.textPrimary, w: FontWeight.w600, ls: 0.14, h: 20 / 14)),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}