import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/theme/risk_palette.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/gauge_ring.dart';
import '../../domain/entities/progress_summary.dart';
import 'trend_chart.dart';

Widget _rich(BuildContext context, List<TextSegment> parts, {double size = 12, double h = 16.5 / 12}) {
  final c = context.colors;
  return Text.rich(
    TextSpan(
      children: [
        for (final p in parts)
          TextSpan(
            text: p.text,
            style: p.bold
                ? AppText.body(size, c.textPrimary, w: FontWeight.w600, h: h)
                : AppText.body(size, c.textSecondary, h: h),
          ),
      ],
    ),
  );
}

class TrajectoryCard extends StatelessWidget {
  final ProgressSummary d;
  const TrajectoryCard({super.key, required this.d});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final big = dark ? Colors.white : Colors.black;
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text('BURNOUT INDEX\nTRAJECTORY',
                    style: AppText.body(12, c.textSecondary, w: FontWeight.w500, ls: 0.6, h: 16 / 12)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: dark ? c.chipBg : const Color(0xFFEFEEEA),
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.show_chart, size: 12, color: dark ? const Color(0xFFFDF1CC) : c.link),
                    const SizedBox(width: 4),
                    Text(d.deltaLabel,
                        style: AppText.body(11, dark ? const Color(0xFFFDF1CC) : c.link,
                            w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('${d.index}',
                  style: AppText.heading(28, big, ls: -0.7, h: 36 / 28).copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(width: 4),
              Text('/100', style: AppText.heading(18, c.hint, ls: -0.09, h: 24 / 18)),
              const SizedBox(width: 8),
              Flexible(
                child: Text(d.stageLabel,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.body(12, c.textSecondary, w: FontWeight.w500, ls: 0.24, h: 16 / 12)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TrendChart(points: d.trend, initialSelected: d.selectedDay),
        ],
      ),
    );
  }
}

class BalanceCard extends StatelessWidget {
  final ProgressSummary d;
  const BalanceCard({super.key, required this.d});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final p = RiskPalette.of(context);
    final studyColor = dark ? const Color(0xFFFDF1CC) : Colors.black;
    final sleepColor = dark ? const Color(0xFF7A8BB8) : const Color(0xFFA5BDFE);

    Widget stat(String label, String value, Color color, {bool end = false, bool unit = true}) => Column(
      crossAxisAlignment: end ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(value, style: AppText.heading(18, color, ls: -0.09, h: 24 / 18)),
            if (unit)
              Text(' /day', style: AppText.body(12, c.hint, h: 18 / 12)),
          ],
        ),
      ],
    );

    final divider = Container(width: 1, height: 32, color: dark ? c.border : const Color(0xFFEFEEEA));

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.balance, size: 17, color: dark ? const Color(0xFFFDF1CC) : c.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text('Study vs. Sleep Harmony',
                    style: AppText.heading(18, c.textPrimary, ls: -0.09, h: 24 / 18)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: dark ? const Color(0x26FF8A8A) : const Color(0xFFFFDAD6),
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: Text('Deficit Zone',
                    style: AppText.body(11, p.riskStripFg, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              stat('Avg Study Load', '${d.avgStudy} hrs', dark ? Colors.white : Colors.black),
              divider,
              stat('Avg Sleep Recorded', '${d.avgSleep} hrs', c.link),
              divider,
              stat('Ratio', d.ratio, p.risk, end: true, unit: false),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Weekly Balance Timeline',
                  style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
              Row(
                children: [
                  Container(width: 8, height: 8, decoration: BoxDecoration(color: studyColor, shape: BoxShape.circle)),
                  const SizedBox(width: 4),
                  Text('Study', style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33)),
                  const SizedBox(width: 8),
                  Container(width: 8, height: 8, decoration: BoxDecoration(color: sleepColor, shape: BoxShape.circle)),
                  const SizedBox(width: 4),
                  Text('Sleep', style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 80,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < d.bars.length; i++) ...[
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        _bar(44 * d.bars[i].studyShare, studyColor),
                        const SizedBox(height: 4),
                        _bar(44 * (1 - d.bars[i].studyShare), sleepColor),
                        const SizedBox(height: 4),
                        Text(d.bars[i].letter,
                            style: AppText.body(10, i == d.highlightBar ? c.textPrimary : c.hint,
                                w: i == d.highlightBar ? FontWeight.w600 : FontWeight.w400, h: 20 / 10)),
                      ],
                    ),
                  ),
                  if (i != d.bars.length - 1) const SizedBox(width: 6),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: p.inset,
              borderRadius: BorderRadius.circular(8),
              border: dark ? Border.all(color: c.border) : null,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, size: 15, color: c.textSecondary),
                const SizedBox(width: 10),
                Expanded(child: _rich(context, d.balanceInsight)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bar(double h, Color color) => Container(
    height: h,
    width: double.infinity,
    decoration: BoxDecoration(
      color: color,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(2)),
    ),
  );
}

class AdherenceCard extends StatelessWidget {
  final ProgressSummary d;
  const AdherenceCard({super.key, required this.d});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final p = RiskPalette.of(context);
    final big = dark ? Colors.white : Colors.black;

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.check_circle_outline, size: 17, color: dark ? const Color(0xFFFDF1CC) : c.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text('Protocol Adherence vs. Risk',
                    style: AppText.heading(18, c.textPrimary, ls: -0.09, h: 24 / 18)),
              ),
              Text('Positive\nTrend',
                  textAlign: TextAlign.right,
                  style: AppText.body(12, c.link, w: FontWeight.w600, ls: 0.24, h: 16 / 12)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              GaugeRing(
                size: 80,
                stroke: 7,
                progress: d.adherencePercent / 100,
                color: dark ? const Color(0xFFFDF1CC) : c.primary,
                track: dark ? c.border : const Color(0xFFEFEEEA),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('${d.adherencePercent}%',
                        style: AppText.heading(18, big, ls: -0.09, h: 18 / 18)),
                    Text('COMPLETED', style: AppText.body(9, c.hint, h: 11.25 / 9)),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Cognitive Decompression Impact',
                        style: AppText.body(14, c.textPrimary, w: FontWeight.w600, ls: 0.14, h: 20 / 14)),
                    const SizedBox(height: 4),
                    _rich(context, d.adherenceText, h: 19.5 / 12),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: p.inset,
              borderRadius: BorderRadius.circular(8),
              border: dark ? Border.all(color: c.border) : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Recommended micro-habit',
                    style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                Flexible(
                  child: Text(d.microHabit,
                      textAlign: TextAlign.right,
                      style: AppText.body(11, dark ? const Color(0xFFFDF1CC) : c.primary,
                          w: FontWeight.w600, ls: 0.33, h: 14 / 11)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MilestonesCard extends StatelessWidget {
  final List<Milestone> items;
  const MilestonesCard({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    const gold = Color(0xFFFDF1CC);

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.emoji_events_outlined, size: 16, color: dark ? gold : c.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text('Milestones & Recovery Wins',
                    style: AppText.heading(18, c.textPrimary, ls: -0.09, h: 24 / 18)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < items.length; i++)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: 24,
                    child: Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        if (i != items.length - 1)
                          Positioned(
                            top: 14,
                            bottom: -8,
                            child: Container(width: 2, color: dark ? c.border : const Color(0xFFEFEEEA)),
                          ),
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              color: items[i].gold
                                  ? (dark ? gold : const Color(0xFFEEE2BE))
                                  : (dark ? c.chipBg : const Color(0xFFDAE2FF)),
                              shape: BoxShape.circle,
                              boxShadow: [BoxShadow(color: c.surface, spreadRadius: 4)],
                            ),
                            alignment: Alignment.center,
                            child: Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: items[i].gold
                                    ? (dark ? const Color(0xFF010736) : const Color(0xFF211B05))
                                    : (dark ? gold : c.secondary),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: i == items.length - 1 ? 0 : 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(items[i].time,
                              style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                          const SizedBox(height: 2),
                          Text(items[i].title,
                              style: AppText.body(14, c.textPrimary, w: FontWeight.w600, ls: 0.14, h: 20 / 14)),
                          Text(items[i].subtitle, style: AppText.body(12, c.hint, h: 18 / 12)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}