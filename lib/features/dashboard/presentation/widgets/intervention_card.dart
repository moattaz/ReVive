import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../domain/entities/dashboard_summary.dart';

class InterventionCard extends StatelessWidget {
  final Intervention data;
  final VoidCallback? onAction;
  const InterventionCard({super.key, required this.data, this.onAction});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final hi = data.highlighted;

    final bg = (!dark && hi) ? c.accent : c.surface;
    final border = dark
        ? Border.all(color: hi ? const Color(0x66FDF1CC) : c.border)
        : null;

    final tagBg = dark ? (hi ? const Color(0xFFFDF1CC) : c.chipBg) : (hi ? Colors.white : c.chipBg);
    final tagFg = dark ? (hi ? const Color(0xFF010736) : const Color(0xFFFDF1CC))
        : (hi ? c.onAccentContainer : c.onChip);
    final titleColor = dark ? Colors.white : (hi ? c.onAccentContainer : c.primary);
    final bodyColor = dark ? c.textSoft : (hi ? const Color(0xFF4E472C) : c.textSecondary);
    final footColor = dark ? (hi ? const Color(0xFFFDF1CC) : c.textSoft)
        : (hi ? c.onAccentContainer : c.textSecondary);

    Color btnBg;
    Color btnFg;
    Border? btnBorder;
    if (dark) {
      btnBg = hi ? const Color(0xFFFDF1CC) : c.chipBg;
      btnFg = hi ? const Color(0xFF010736) : const Color(0xFFFDF1CC);
      btnBorder = hi ? null : Border.all(color: const Color(0x33FDF1CC));
    } else {
      btnBg = hi ? c.primary : c.secondary;
      btnFg = Colors.white;
      btnBorder = null;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: border,
        boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 1)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: tagBg, borderRadius: BorderRadius.circular(9999)),
                child: Text(data.tag,
                    style: AppText.body(11, tagFg, w: FontWeight.w600, ls: 0.55, h: 14 / 11)),
              ),
              Icon(hi ? Icons.bedtime_outlined : Icons.air,
                  size: 18, color: dark ? const Color(0xFFFDF1CC) : titleColor),
            ],
          ),
          const SizedBox(height: 8),
          Text(data.title, style: AppText.heading(18, titleColor, ls: -0.09, h: 24 / 18)),
          const SizedBox(height: 4),
          Text(data.body, style: AppText.body(12, bodyColor, h: 19.5 / 12)),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(data.footerLabel,
                  style: AppText.body(12, footColor, w: FontWeight.w500, ls: 0.24, h: 16 / 12)),
              GestureDetector(
                onTap: onAction,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: hi ? 6 : 6),
                  decoration: BoxDecoration(
                    color: btnBg,
                    borderRadius: BorderRadius.circular(9999),
                    border: btnBorder,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (!hi) ...[
                        Icon(Icons.play_arrow_rounded, size: 14, color: btnFg),
                        const SizedBox(width: 4),
                      ],
                      Text(data.actionLabel,
                          style: AppText.body(12, btnFg,
                              w: dark && hi ? FontWeight.w600 : FontWeight.w500, ls: 0.24, h: 16 / 12)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}