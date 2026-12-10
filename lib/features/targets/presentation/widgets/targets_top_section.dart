import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/theme/risk_palette.dart';
import '../../domain/entities/targets_summary.dart';

class TargetsHeader extends StatelessWidget {
  final int offTarget;
  const TargetsHeader({super.key, required this.offTarget});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final p = RiskPalette.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: dark ? c.chipBg : const Color(0xFFDAE2FF),
                borderRadius: BorderRadius.circular(9999),
              ),
              child: Text('Clinical Benchmarks',
                  style: AppText.body(11, dark ? const Color(0xFFFDF1CC) : const Color(0xFF001946),
                      w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
            ),
            const SizedBox(width: 8),
            Container(width: 6, height: 6, decoration: BoxDecoration(color: p.risk, shape: BoxShape.circle)),
            const SizedBox(width: 4),
            Text('$offTarget metrics off-target',
                style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
          ],
        ),
        const SizedBox(height: 4),
        Text('Biometric & Behavioral Benchmarks',
            style: AppText.heading(20, dark ? Colors.white : c.primary, ls: -0.2, h: 28 / 20)),
        const SizedBox(height: 2),
        Text('Measured against optimal student cognitive performance baselines.',
            style: AppText.body(12, c.textSecondary, h: 18 / 12)),
      ],
    );
  }
}

class TimeRangeTabs extends StatelessWidget {
  final int index;
  final ValueChanged<int> onChanged;
  const TimeRangeTabs({super.key, required this.index, required this.onChanged});

  static const _labels = ['Day', '7-Day Avg', '30-Day Trend'];

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: dark ? c.surface : c.pill,
        borderRadius: BorderRadius.circular(9999),
        border: dark ? Border.all(color: c.border) : null,
      ),
      child: Row(
        children: List.generate(3, (i) {
          final on = i == index;
          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onChanged(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(vertical: 6),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: on ? (dark ? const Color(0xFFFDF1CC) : Colors.white) : Colors.transparent,
                  borderRadius: BorderRadius.circular(9999),
                  boxShadow: on
                      ? const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 1)]
                      : null,
                ),
                child: Text(
                  _labels[i],
                  style: AppText.body(
                    12,
                    on ? (dark ? const Color(0xFF010736) : c.primary) : c.textSecondary,
                    w: on ? FontWeight.w600 : FontWeight.w500,
                    ls: 0.24,
                    h: 16 / 12,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class ForecastBanner extends StatelessWidget {
  final TargetsSummary data;
  const ForecastBanner({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    const gold = Color(0xFFFDF1CC);
    final bg = dark ? c.surface : const Color(0xFFEEE2BE);
    final label = dark ? gold : const Color(0xFF4E472C);
    final title = dark ? Colors.white : c.primary;
    final body = dark ? c.textSoft : const Color(0xFF4E472C);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: dark ? Border.all(color: const Color(0x66FDF1CC)) : null,
        boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 2)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: dark ? c.chipBg : const Color(0xCCFFFFFF),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.timer_outlined, size: 17, color: dark ? gold : c.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('SYSTEM PROJECTION',
                        style: AppText.body(11, label, w: FontWeight.w500, ls: 0.55, h: 14 / 11)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: dark ? c.chipBg : const Color(0xE6FFFFFF),
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      child: Text(data.pValue,
                          style: AppText.body(11, dark ? gold : c.primary, w: FontWeight.w600, ls: 0.33, h: 14 / 11)),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(data.bannerTitle, style: AppText.heading(18, title, ls: -0.09, h: 24 / 18)),
                const SizedBox(height: 2),
                Text(data.bannerBody, style: AppText.body(12, body, h: 18 / 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PeerCohortCard extends StatelessWidget {
  final String body;
  const PeerCohortCard({super.key, required this.body});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: dark ? c.surface : c.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
        border: dark ? Border.all(color: c.border) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.verified_user_outlined, size: 18, color: dark ? const Color(0xFFFDF1CC) : c.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text('Peer Group Normative Cohort',
                    style: AppText.heading(18, dark ? Colors.white : c.primary, ls: -0.09, h: 24 / 18)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(body, style: AppText.body(12, c.textSecondary, h: 18 / 12)),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {}, // TODO: push protocol to weekly planner
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: dark ? const Color(0xFFFDF1CC) : c.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Text('Apply AI Protocol to Weekly Planner',
                  style: AppText.body(12, dark ? const Color(0xFF010736) : Colors.white,
                      w: FontWeight.w600, ls: 0.24, h: 16 / 12)),
            ),
          ),
        ],
      ),
    );
  }
}