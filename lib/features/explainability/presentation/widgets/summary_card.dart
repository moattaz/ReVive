import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/explainability_summary.dart';
import 'shap_palette.dart';

class SummaryCard extends StatelessWidget {
  final ExplainabilitySummary data;
  const SummaryCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final p = ShapPalette.of(context);
    final big = dark ? Colors.white : c.primary;

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('BURNOUT INDEX',
                        style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.55, h: 14 / 11)),
                    const SizedBox(height: 2),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text('${data.index}',
                            style: AppText.heading(28, big, ls: -0.56, h: 36 / 28)
                                .copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(width: 6),
                        Text('/ 100', style: AppText.body(14, c.textSecondary, h: 20 / 14)),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: p.riskBg, borderRadius: BorderRadius.circular(9999)),
                    child: Text(data.riskLabel,
                        style: AppText.body(11, p.riskFg, w: FontWeight.w600, ls: 0.33, h: 14 / 11)),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.verified_outlined, size: 12, color: c.link),
                      const SizedBox(width: 4),
                      Text('Confidence: ${data.confidence}%',
                          style: AppText.body(11, c.link, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: c.surfaceVariant,
              borderRadius: BorderRadius.circular(8),
              border: dark ? Border.all(color: c.border) : null,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_rounded, size: 17, color: dark ? const Color(0xFFFDF1CC) : c.secondary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Here is exactly which daily habits pushed your burnout score up or down over the past 7 days.',
                    style: AppText.body(12, c.textPrimary, h: 18 / 12),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _Legend(color: p.risk, label: 'Risk Amplifiers (+${data.amplifiersPct}%)'),
              _Legend(color: p.protect, label: 'Protective Buffer (-${data.bufferPct}%)'),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(9999),
            child: SizedBox(
              height: 8,
              child: Row(
                children: [
                  Expanded(flex: data.amplifiersPct, child: Container(color: p.risk)),
                  Expanded(flex: data.bufferPct, child: Container(color: p.protect)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;
  const _Legend({required this.color, required this.label});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
      const SizedBox(width: 4),
      Text(label, style: AppText.body(11, color, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
    ],
  );
}