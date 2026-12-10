import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../providers/dashboard_provider.dart';
import '../widgets/balance_rings_card.dart';
import '../widgets/hero_gauge_card.dart';
import '../widgets/intervention_card.dart';
import '../widgets/sanctuary_card.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final dark = context.isDark;
    final async = ref.watch(dashboardProvider);
    final heading = dark ? Colors.white : c.primary;

    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: AppTopBar(
        title: 'Dashboard',
        onProfile: () => context.push(Routes.profile),
      ),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Something went wrong')),
        data: (d) => Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Greeting
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.wb_sunny_outlined,
                                  size: 14,
                                  color: c.textSoft,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  d.dateLabel,
                                  style: AppText.body(
                                    12,
                                    c.textSoft,
                                    w: FontWeight.w500,
                                    ls: 0.24,
                                    h: 16 / 12,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Good morning, ${d.userName}',
                              style: AppText.heading(
                                24,
                                heading,
                                ls: -0.6,
                                h: 32 / 24,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Daily Energy & Recovery Forecast',
                              style: AppText.body(14, c.textSoft, h: 20 / 14),
                            ),
                          ],
                        ),
                      ),GestureDetector(
                        onTap: () => context.push(Routes.progress),
                        child: Container(  width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: dark ? c.surface : c.accent,
                            borderRadius: BorderRadius.circular(12),
                            border: dark ? Border.all(color: c.border) : null,
                          ),
                          child: Icon(
                            Icons.spa,
                            size: 20,
                            color: dark ? const Color(0xFFFDF1CC) : c.primary,
                          ), ),
                      ),
                     
                    ],
                  ),
                  const SizedBox(height: 24),
                  HeroGaugeCard(data: d),
                  const SizedBox(height: 16),
                  BalanceRingsCard(rings: d.rings),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Stage-Specific Interventions',
                        style: AppText.heading(
                          18,
                          heading,
                          ls: -0.09,
                          h: 24 / 18,
                        ),
                      ),
                      Text(
                        'View all',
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
                  const SizedBox(height: 8),
                  for (final i in d.interventions) ...[
                    InterventionCard(data: i),
                    const SizedBox(height: 8),
                  ],
                  const SizedBox(height: 8),
                  SanctuaryCard(
                    tag: d.sanctuaryTag,
                    title: d.sanctuaryTitle,
                    body: d.sanctuaryBody,
                  ),
                ],
              ),
            ),
            // Floating log pill
            Positioned(
              left: 0,
              right: 0,
              bottom: 16,
              child: Center(
                child: GestureDetector(
                  onTap: () => context.push(Routes.checkIn),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: dark ? const Color(0xFFFDF1CC) : c.primary,
                      borderRadius: BorderRadius.circular(9999),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x1A000000),
                          offset: Offset(0, 20),
                          blurRadius: 25,
                          spreadRadius: -5,
                        ),
                        BoxShadow(
                          color: Color(0x1A000000),
                          offset: Offset(0, 8),
                          blurRadius: 10,
                          spreadRadius: -6,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.add,
                          size: 14,
                          color: dark ? const Color(0xFF010736) : c.background,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "Log Today's Data",
                          style: AppText.body(
                            14,
                            dark ? const Color(0xFF010736) : c.background,
                            w: FontWeight.w600,
                            ls: 0.35,
                            h: 20 / 14,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: dark
                                ? const Color(0xFF010736)
                                : const Color(0xFFDAE2FF),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
