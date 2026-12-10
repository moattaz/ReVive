import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/gauge_ring.dart';
import '../../domain/entities/dashboard_summary.dart';

class HeroGaugeCard extends StatelessWidget {
  final DashboardSummary data;
  const HeroGaugeCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final stageBg = dark ? const Color(0x26FDF1CC) : c.accentContainer;
    final stageBorder = dark ? Border.all(color: const Color(0x4DFDF1CC)) : null;
    final dot = dark ? const Color(0xFFFDF1CC) : c.secondary;
    final stageText = dark ? const Color(0xFFFDF1CC) : c.onAccentContainer;
    final ringColor = dark ? const Color(0xFFFDF1CC) : c.secondary;
    final track = dark ? c.border : c.divider;
    final strong = dark ? Colors.white : c.primary;

    return AppCard(
      child: Column(
        children: [
          Row(
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                      color: stageBg, borderRadius: BorderRadius.circular(9999), border: stageBorder),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(width: 8, height: 8, decoration: BoxDecoration(color: dot, shape: BoxShape.circle)),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(data.stageLabel,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.body(14, stageText, w: FontWeight.w600, ls: 0.14, h: 20 / 14)),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: c.surfaceVariant,
                  shape: BoxShape.circle,
                  border: dark ? Border.all(color: c.border) : null,
                ),
                child: Icon(Icons.info_outline, size: 15, color: c.textSoft),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GaugeRing(
            progress: data.riskScore / 100,
            color: ringColor,
            track: track,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${data.riskScore}',
                        style: AppText.heading(28, strong, ls: -0.56, h: 1)
                            .copyWith(fontWeight: FontWeight.w700)),
                    Icon(Icons.trending_up, size: 14, color: strong),
                  ],
                ),
                const SizedBox(height: 2),
                Text('BURNOUT RISK',
                    style: AppText.body(11, c.textSoft, w: FontWeight.w500, ls: 0.55, h: 14 / 11)),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.warning_amber_rounded, size: 18, color: strong),
              const SizedBox(width: 4),
              Text(data.levelLabel, style: AppText.heading(18, strong, ls: -0.09, h: 24 / 18)),
            ],
          ),
          const SizedBox(height: 4),
          Text(data.explanation,
              textAlign: TextAlign.center,
              style: AppText.body(14, c.textSoft, h: 20 / 14)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: c.surfaceVariant,
              borderRadius: BorderRadius.circular(8),
              border: dark ? Border.all(color: c.border) : null,
            ),
            child: Row(
              children: [
                Icon(Icons.psychology_outlined, size: 15, color: c.textSoft),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(data.latencyLabel,
                      style: AppText.body(12, c.textSoft, w: FontWeight.w500, ls: 0.24, h: 16 / 12)),
                ),
                Text(data.latencyValue,
                    textAlign: TextAlign.right,
                    style: AppText.body(14, dark ? const Color(0xFFFDF1CC) : c.primary,
                        w: FontWeight.w600, ls: 0.14, h: 20 / 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}