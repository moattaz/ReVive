import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../domain/entities/explainability_summary.dart';

class TakeawayCard extends StatelessWidget {
  final ExplainabilitySummary data;
  const TakeawayCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    const gold = Color(0xFFFDF1CC);

    final bg = dark ? c.surface : const Color(0xFFEEE2BE);
    final label = dark ? gold : const Color(0xFF4E472C);
    final title = dark ? Colors.white : const Color(0xFF211B05);
    final body = dark ? c.textSoft : const Color(0xFF4E472C);
    final underline = dark ? gold : const Color(0xFF455D97);

    final titleStyle = AppText.heading(18, title, ls: -0.09, h: 24.75 / 18);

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
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: dark ? c.chipBg : Colors.white,
              shape: BoxShape.circle,
              boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 1)],
            ),
            child: Icon(Icons.lightbulb_outline, size: 18, color: dark ? gold : c.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('AI TAKEAWAY',
                        style: AppText.body(11, label, w: FontWeight.w600, ls: 0.55, h: 14 / 11)),
                    const SizedBox(width: 6),
                    Container(width: 4, height: 4, decoration: BoxDecoration(color: label, shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    Text('High Impact',
                        style: AppText.body(11, label, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                  ],
                ),
                const SizedBox(height: 4),
                Text.rich(
                  TextSpan(
                    style: titleStyle,
                    children: [
                      TextSpan(text: data.takeawayLead),
                      TextSpan(
                        text: data.takeawayKey,
                        style: titleStyle.copyWith(
                          decoration: TextDecoration.underline,
                          decorationColor: underline,
                          decorationThickness: 2,
                        ),
                      ),
                      TextSpan(text: data.takeawayRest),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(data.takeawayBody, style: AppText.body(12, body, h: 18 / 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}