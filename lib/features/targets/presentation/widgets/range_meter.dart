import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/theme/risk_palette.dart';

class RangeMeter extends StatelessWidget {
  final double zoneStart, zoneEnd, fill, marker;
  final String low, mid, high;
  const RangeMeter({
    super.key,
    required this.zoneStart,
    required this.zoneEnd,
    required this.fill,
    required this.marker,
    required this.low,
    required this.mid,
    required this.high,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final p = RiskPalette.of(context);
    final lab = AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11);

    return Column(
      children: [
        LayoutBuilder(builder: (_, cs) {
          final w = cs.maxWidth;
          return SizedBox(
            height: 12,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(9999),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Container(color: p.track),
                        Positioned(left: 0, top: 0, bottom: 0, width: w * fill, child: Container(color: p.fillTint)),
                        Positioned(
                          left: w * zoneStart,
                          top: 0,
                          bottom: 0,
                          width: w * (zoneEnd - zoneStart),
                          child: Container(
                            decoration: BoxDecoration(color: p.zone, borderRadius: BorderRadius.circular(2)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: w * marker - 3,
                  top: 0,
                  bottom: 0,
                  width: 6,
                  child: Container(
                    decoration: BoxDecoration(color: p.risk, borderRadius: BorderRadius.circular(9999)),
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(low, style: lab),
              Text(mid, style: lab.copyWith(color: c.link)),
              Text(high, style: lab),
            ],
          ),
        ),
      ],
    );
  }
}

class CompareBar extends StatelessWidget {
  final String label, value;
  final double fill;
  final bool danger;
  const CompareBar({super.key, required this.label, required this.value, required this.fill, this.danger = false});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final p = RiskPalette.of(context);
    final color = danger ? p.risk : p.ok;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
            Text(value,
                style: AppText.body(11, danger ? (context.isDark ? Colors.white : c.primary) : c.link,
                    w: danger ? FontWeight.w600 : FontWeight.w500, ls: 0.33, h: 14 / 11)),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          height: 10,
          width: double.infinity,
          decoration: BoxDecoration(color: p.track, borderRadius: BorderRadius.circular(9999)),
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: fill.clamp(0.0, 1.0),
            child: Container(decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(9999))),
          ),
        ),
      ],
    );
  }
}