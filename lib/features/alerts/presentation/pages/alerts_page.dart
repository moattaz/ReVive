import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../providers/alerts_provider.dart';
import '../widgets/alert_card.dart';
import '../widgets/diagnostic_card.dart';
import '../widgets/support_card.dart';

class AlertsPage extends ConsumerWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final dark = context.isDark;
    final async = ref.watch(alertsProvider);
    final notifier = ref.read(alertsProvider.notifier);

    return Scaffold(
      appBar: AppTopBar(
        title: 'Smart Alerts',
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
        data: (s) {
          final o = s.overview;
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'NEURAL HEALTH MONITOR',
                      style: AppText.body(
                        11,
                        c.link,
                        w: FontWeight.w500,
                        ls: 0.55,
                        h: 14 / 11,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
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
                              color: dark
                                  ? const Color(0xFFFDF1CC)
                                  : c.secondary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Live Stream',
                            style: AppText.body(
                              11,
                              dark
                                  ? const Color(0xFFFDF1CC)
                                  : const Color(0xFF001946),
                              w: FontWeight.w500,
                              ls: 0.33,
                              h: 14 / 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Real-time threshold drift & risk notifications tailored to your academic rhythms.',
                  style: AppText.body(14, c.textSecondary, h: 20 / 14),
                ),
                const SizedBox(height: 24),
                DiagnosticCard(
                  driftRatios: o.driftRatios,
                  updatedLabel: o.updatedLabel,
                  loading: s.recalibrating,
                  onRecalibrate: notifier.recalibrate,
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Text(
                      'Active Drift Signals',
                      style: AppText.heading(
                        18,
                        c.textPrimary,
                        ls: -0.09,
                        h: 24 / 18,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: dark ? c.chipBg : c.pill,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${o.items.length}',
                        style: AppText.body(
                          11,
                          dark ? const Color(0xFFFDF1CC) : c.textSecondary,
                          w: FontWeight.w600,
                          ls: 0.33,
                          h: 14 / 11,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Filter Trajectory',
                      style: AppText.body(
                        12,
                        c.link,
                        w: FontWeight.w500,
                        ls: 0.24,
                        h: 16 / 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                for (final a in o.items) ...[
                  AlertCard(a: a, onDismiss: () => notifier.dismiss(a.id)),
                  const SizedBox(height: 16),
                ],
                const SizedBox(height: 8),
                const SupportCard(),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.lock_outline, size: 12, color: c.hint),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Predictive model calibrated to university quarter cycles.',
                        textAlign: TextAlign.center,
                        style: AppText.body(
                          11,
                          c.hint,
                          w: FontWeight.w500,
                          ls: 0.33,
                          h: 14 / 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
