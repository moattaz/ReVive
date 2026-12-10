import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';

class PlanBanner extends StatelessWidget {
  const PlanBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    const gold = Color(0xFFFDF1CC);

    final bg = dark ? c.surface : const Color(0xFFEEE2BE);
    final pillBg = dark ? const Color(0x99010736) : const Color(0xB3FAF9F5);
    final stripBg = dark ? const Color(0x80010736) : const Color(0x80FAF9F5);
    final title = dark ? Colors.white : const Color(0xFF211B05);
    final body = dark ? c.textSoft : const Color(0xFF4E472C);
    final strong = dark ? gold : const Color(0xFF211B05);
    final dot = dark ? gold : c.secondary;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: dark ? Border.all(color: const Color(0x66FDF1CC)) : null,
        boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 2)],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(9999),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            color: pillBg,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(width: 6, height: 6, decoration: BoxDecoration(color: dot, shape: BoxShape.circle)),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text('Stage 2 Personalized Recovery Guidelines',
                                      style: AppText.body(11, dark ? Colors.white : c.textPrimary,
                                          w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text('Intervention Plan', style: AppText.heading(18, title, ls: -0.09, h: 24 / 18)),
                      const SizedBox(height: 4),
                      Text('Targeted micro-adjustments calibrated from your latest SHAP biometric & academic study strain signals.',
                          style: AppText.body(12, body, h: 19.5 / 12)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: dark ? c.chipBg : const Color(0xCCFAF9F5),
                    shape: BoxShape.circle,
                    boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 2)],
                  ),
                  child: Icon(Icons.graphic_eq, size: 18, color: dark ? gold : c.primary),
                ),
              ],
            ),
          ),
          Container(
            color: stripBg,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
            child: Row(
              children: [
                Icon(Icons.trending_flat, size: 15, color: strong),
                const SizedBox(width: 6),
                Expanded(
                  child: Text('Current: Stage 2 Early Overload',
                      style: AppText.body(11, strong, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text('Target: Stage 0 Baseline',
                      textAlign: TextAlign.right,
                      style: AppText.body(11, body, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                ),
                const SizedBox(width: 4),
                Icon(Icons.flag_outlined, size: 11, color: body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}