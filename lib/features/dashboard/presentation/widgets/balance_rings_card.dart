import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/concentric_rings.dart';
import '../../domain/entities/dashboard_summary.dart';

class BalanceRingsCard extends StatelessWidget {
  final List<MetricRing> rings;
  const BalanceRingsCard({super.key, required this.rings});

  IconData _icon(RingKind k) => switch (k) {
    RingKind.sleep => Icons.nights_stay_outlined,
    RingKind.study => Icons.menu_book_outlined,
    RingKind.task => Icons.task_alt,
  };

  Color _iconBg(BuildContext context, RingKind k) {
    if (context.isDark) return const Color(0x99203A72);
    return switch (k) {
      RingKind.sleep => const Color(0xFFDAE2FF),
      RingKind.study => const Color(0xFFE3E2DF),
      RingKind.task => const Color(0xFFEEE2BE),
    };
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final title = dark ? Colors.white : c.primary;
    final value = dark ? const Color(0xFFFDF1CC) : c.primary;

    // NOTE: ring colors are approximated from the design; refine from the exported SVGs if needed.
    final ringColors = dark
        ? const [Color(0xFF7A8BB8), Color(0xFFB8C7E8), Color(0xFFFDF1CC)]
        : const [Color(0xFF455D97), Color(0xFF263772), Color(0xFF0F1743)];

    return AppCard(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Daily Balance Rings',
                        style: AppText.heading(18, title, ls: -0.09, h: 24 / 18)),
                    Text('Recovery vs. Cognitive Outflow',
                        style: AppText.body(12, c.textSoft, h: 18 / 12)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: c.pill,
                  borderRadius: BorderRadius.circular(9999),
                  border: dark ? Border.all(color: c.border) : null,
                ),
                child: Text('Real-time',
                    style: AppText.body(11, dark ? const Color(0xFFFDF1CC) : c.textSecondary,
                        w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ConcentricRings(
            progress: rings.map((r) => r.progress).toList(),
            colors: ringColors,
            track: dark ? c.border : c.pill,
            center: Icon(Icons.self_improvement, size: 22, color: title),
          ),
          const SizedBox(height: 20),
          for (final r in rings) ...[
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: c.surfaceVariant,
                borderRadius: BorderRadius.circular(8),
                border: dark ? Border.all(color: c.border) : null,
              ),
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(color: _iconBg(context, r.kind), shape: BoxShape.circle),
                    child: Icon(_icon(r.kind), size: 14, color: dark ? c.textSoft : c.primary),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(r.label,
                            style: AppText.body(12, dark ? Colors.white : c.primary,
                                w: FontWeight.w500, ls: 0.24, h: 15 / 12)),
                        Text(r.detail, style: AppText.body(12, c.textSoft, h: 18 / 12)),
                      ],
                    ),
                  ),
                  Text(r.percentLabel,
                      style: AppText.body(14, r.isAlert ? c.danger : value,
                          w: FontWeight.w600, ls: 0.14, h: 20 / 14)),
                ],
              ),
            ),
            if (r != rings.last) const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}