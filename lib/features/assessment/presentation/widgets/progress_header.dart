import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';

class ProgressHeader extends StatelessWidget {
  final int step; // 1 or 2
  final String stepTitle;
  const ProgressHeader({super.key, required this.step, required this.stepTitle});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final first = step == 1;
    final leftStyle = first
        ? AppText.body(12, c.link, w: FontWeight.w500, ls: 0.6, h: 16 / 12)
        : AppText.body(12, c.textSecondary, w: FontWeight.w500, ls: 0.24, h: 16 / 12);
    final rightColor = first ? c.textSecondary : (dark ? const Color(0xFFFDF1CC) : c.primary);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(first ? 'STEP 1 OF 2' : 'Step 2 of 2', style: leftStyle),
            Text(stepTitle,
                style: AppText.body(12, rightColor, w: FontWeight.w500, ls: 0.24, h: 16 / 12)),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          height: 8,
          width: double.infinity,
          decoration: BoxDecoration(
            color: dark ? c.surface : c.pill,
            borderRadius: BorderRadius.circular(9999),
            border: dark ? Border.all(color: c.border) : null,
          ),
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: first ? 0.5 : 1,
            child: Container(
              decoration: BoxDecoration(
                color: dark ? const Color(0xFFFDF1CC) : c.primary,
                borderRadius: BorderRadius.circular(9999),
              ),
            ),
          ),
        ),
      ],
    );
  }
}