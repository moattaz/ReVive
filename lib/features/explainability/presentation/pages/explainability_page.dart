import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../providers/explainability_provider.dart';
import '../widgets/evidence_gallery.dart';
import '../widgets/factor_card.dart';
import '../widgets/summary_card.dart';
import '../widgets/takeaway_card.dart';

class ExplainabilityPage extends ConsumerWidget {
  const ExplainabilityPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final dark = context.isDark;
    final async = ref.watch(explainabilityProvider);
    final heading = dark ? Colors.white : c.primary;
    final ctaBg = dark ? const Color(0xFFFDF1CC) : c.primary;
    final ctaFg = dark ? const Color(0xFF010736) : Colors.white;

    return Scaffold(
      appBar: AppTopBar(title: 'Insights / Shap Analysis', onProfile: () => context.push(Routes.profile)),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => const Center(child: Text('Something went wrong')),
        data: (d) => SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sub-header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: dark ? c.chipBg : const Color(0xFFDAE2FF),
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.analytics_outlined, size: 12, color: dark ? const Color(0xFFFDF1CC) : const Color(0xFF001946)),
                        const SizedBox(width: 6),
                        Text('SHAP Feature Attribution',
                            style: AppText.body(11, dark ? const Color(0xFFFDF1CC) : const Color(0xFF001946),
                                w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                            color: dark ? const Color(0xFFFDF1CC) : c.secondary, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 4),
                      Text('7-Day Rolling Model',
                          style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text('Transparent AI insights. We break down the exact biological and study rhythms driving your state.',
                  style: AppText.body(12, c.textSecondary, h: 18 / 12)),
              const SizedBox(height: 16),
              SummaryCard(data: d),
              const SizedBox(height: 24),
              Row(
                children: [
                  Icon(Icons.bar_chart, size: 16, color: heading),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('Top Contributing Factors',
                        style: AppText.heading(18, heading, ls: -0.09, h: 24 / 18)),
                  ),
                  Icon(Icons.help_outline, size: 20, color: c.hint),
                ],
              ),
              const SizedBox(height: 16),
              for (final f in d.factors) ...[
                FactorCard(f: f),
                const SizedBox(height: 8),
              ],
              const SizedBox(height: 16),
              const EvidenceGallery(),
              const SizedBox(height: 24),
              TakeawayCard(data: d),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () => context.go(Routes.plan),
                child: Container(
                  height: 48,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: ctaBg,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 1)],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('View Recommended Interventions',
                          style: AppText.body(14, ctaFg, w: FontWeight.w600, ls: 0.14, h: 20 / 14)),
                      const SizedBox(width: 8),
                      Icon(Icons.arrow_forward, size: 12, color: ctaFg),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text('Interventions adapt automatically as your daily habits change.',
                    textAlign: TextAlign.center,
                    style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}