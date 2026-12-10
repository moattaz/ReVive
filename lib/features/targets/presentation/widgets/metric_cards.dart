import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/theme/risk_palette.dart';
import '../../../../core/widgets/gauge_ring.dart';
import '../../domain/entities/targets_summary.dart';
import 'metric_shell.dart';
import 'range_meter.dart';
import 'sparkline.dart';

class StudySleepCard extends StatelessWidget {
  final StudySleepMetric m;
  const StudySleepCard({super.key, required this.m});

  @override
  Widget build(BuildContext context) => MetricShell(
    title: 'Study-to-Sleep Ratio',
    info: true,
    value: m.value,
    status: m.status,
    statusIcon: Icons.arrow_upward,
    optimal: m.optimal,
    children: [
      RangeMeter(
        zoneStart: m.zoneStart,
        zoneEnd: m.zoneEnd,
        fill: m.fill,
        marker: m.marker,
        low: m.low,
        mid: m.mid,
        high: m.high,
      ),
      StatusStrip(icon: Icons.warning_amber_rounded, text: m.alert),
      RationaleBox(icon: Icons.psychology_outlined, body: m.rationale),
    ],
  );
}

class TaskDensityCard extends StatelessWidget {
  final TaskDensityMetric m;
  const TaskDensityCard({super.key, required this.m});

  @override
  Widget build(BuildContext context) => MetricShell(
    title: 'Task Density',
    hint: '(per study hr)',
    value: m.value,
    status: m.status,
    statusIcon: Icons.shuffle,
    optimal: m.optimal,
    children: [
      Column(
        children: [
          CompareBar(label: 'Current Multi-tasking', value: m.currentLabel, fill: m.currentFill, danger: true),
          const SizedBox(height: 8),
          CompareBar(label: 'Target Single-Task Band', value: m.targetLabel, fill: m.targetFill),
        ],
      ),
      StatusStrip(icon: Icons.speed, text: m.alert, danger: false),
      RationaleBox(icon: Icons.insights, body: m.rationale),
    ],
  );
}

class RecoveryCard extends StatelessWidget {
  final RecoveryMetric m;
  const RecoveryCard({super.key, required this.m});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final p = RiskPalette.of(context);
    final dark = context.isDark;

    return MetricShell(
      title: 'Recovery Buffer Index',
      value: m.value,
      status: m.status,
      statusIcon: Icons.battery_2_bar,
      optimal: m.optimal,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: p.inset,
            borderRadius: BorderRadius.circular(8),
            border: dark ? Border.all(color: c.border) : null,
          ),
          child: Row(
            children: [
              GaugeRing(
                size: 64,
                stroke: 6,
                progress: m.ringProgress,
                color: p.risk,
                track: dark ? c.border : c.divider,
                child: Text(m.ringNumber,
                    style: AppText.heading(18, dark ? Colors.white : c.primary, ls: -0.09, h: 24 / 18)
                        .copyWith(fontWeight: FontWeight.w700)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(width: 8, height: 8, decoration: BoxDecoration(color: p.risk, shape: BoxShape.circle)),
                        const SizedBox(width: 6),
                        Text(m.headline,
                            style: AppText.body(11, c.textPrimary, w: FontWeight.w600, ls: 0.33, h: 14 / 11)),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(m.description, style: AppText.body(12, c.textSecondary, h: 16.5 / 12)),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recommended injection',
                  style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: dark ? c.chipBg : c.pill,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add_circle_outline, size: 12, color: dark ? const Color(0xFFFDF1CC) : c.primary),
                    const SizedBox(width: 4),
                    Text(m.actionLabel,
                        style: AppText.body(11, dark ? const Color(0xFFFDF1CC) : c.primary,
                            w: FontWeight.w600, ls: 0.33, h: 14 / 11)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class SleepRegularityCard extends StatelessWidget {
  final SleepRegularityMetric m;
  const SleepRegularityCard({super.key, required this.m});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final p = RiskPalette.of(context);
    final dark = context.isDark;
    final dayStyle = AppText.body(11, c.hint, w: FontWeight.w500, ls: 0.33, h: 14 / 11);

    return MetricShell(
      title: 'Sleep Regularity Score',
      value: m.value,
      status: m.status,
      statusIcon: Icons.trending_up,
      alert: false,
      optimal: m.optimal,
      children: [
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('7-Day Circadian Alignment',
                    style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                Text(m.variance,
                    style: AppText.body(11, c.link, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
              ],
            ),
            const SizedBox(height: 4),
            Container(
              height: 48,
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: p.inset,
                borderRadius: BorderRadius.circular(8),
                border: dark ? Border.all(color: c.border) : null,
              ),
              child: Sparkline(
                points: m.points,
                line: dark ? const Color(0xFFFDF1CC) : c.secondary,
                target: dark ? const Color(0x66FDF1CC) : const Color(0xFFA5BDFE),
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Mon', style: dayStyle),
                  Text('Wed', style: dayStyle),
                  Text('Fri', style: dayStyle),
                  Text('Sun (Today)', style: dayStyle),
                ],
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: dark ? c.surfaceVariant : const Color(0x99E9E8E4),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(Icons.bedtime, size: 15, color: dark ? const Color(0xFFFDF1CC) : c.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(m.footerLeft,
                    style: AppText.body(11, dark ? const Color(0xFFFDF1CC) : c.primary,
                        w: FontWeight.w600, ls: 0.33, h: 14 / 11)),
              ),
              Text(m.footerRight,
                  style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
            ],
          ),
        ),
      ],
    );
  }
}