import 'package:flutter/material.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';

class ScienceNoteCard extends StatelessWidget {
  const ScienceNoteCard({super.key});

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
        boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 2)],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              AppAssets.scienceNote,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(width: 56, height: 56, color: c.divider),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ReVive Behavioral Science Note',
                    style: AppText.body(11, c.link, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                const SizedBox(height: 2),
                Text('“Recovery in Stage 2 is not passive waiting; it is intentional boundary setting.”',
                    style: AppText.body(12, c.textPrimary, h: 16.5 / 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}