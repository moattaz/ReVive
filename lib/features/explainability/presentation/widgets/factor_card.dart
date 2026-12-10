import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/explainability_summary.dart';
import 'shap_palette.dart';

class FactorCard extends StatelessWidget {
  final ShapFactor f;
  const FactorCard({super.key, required this.f});

  IconData get _icon => switch (f.icon) {
    FactorIcon.sleep => Icons.bedtime_outlined,
    FactorIcon.tasks => Icons.call_split,
    FactorIcon.study => Icons.timelapse,
    FactorIcon.social => Icons.groups_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final p = ShapPalette.of(context);
    final accent = f.protective ? p.protect : p.risk;
    final iconBg = f.protective ? p.protectIconBg : p.riskIconBg;
    final chipBg = f.protective ? p.protectBg : p.riskBg;
    final chipFg = f.protective ? p.protectFg : p.riskFg;
    final strong = c.textPrimary;

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(8)),
                child: Icon(_icon, size: 16, color: accent),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(f.title,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.body(14, c.textPrimary, w: FontWeight.w600, ls: 0.14, h: 20 / 14)),
                    Text(f.category,
                        style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: chipBg, borderRadius: BorderRadius.circular(9999)),
                child: Text(f.deltaLabel,
                    style: AppText.body(11, chipFg, w: FontWeight.w600, ls: 0.33, h: 14 / 11)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            height: 8,
            width: double.infinity,
            decoration: BoxDecoration(color: p.track, borderRadius: BorderRadius.circular(9999)),
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: f.share.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(color: accent, borderRadius: BorderRadius.circular(9999)),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text.rich(
              TextSpan(
                children: [
                  for (final part in f.description)
                    TextSpan(
                      text: part.text,
                      style: part.bold
                          ? AppText.body(12, strong, w: FontWeight.w500, h: 18 / 12)
                          : AppText.body(12, c.textSecondary, h: 18 / 12),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}