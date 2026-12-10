import 'package:flutter/material.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_card.dart';

class SanctuaryCard extends StatelessWidget {
  final String tag, title, body;
  const SanctuaryCard({super.key, required this.tag, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: dark ? Border.all(color: c.border) : null,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                AppAssets.studySpace,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: c.surfaceVariant),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.spa_outlined, size: 12, color: c.link),
                    const SizedBox(width: 4),
                    Text(tag, style: AppText.body(11, c.link, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                  ],
                ),
                const SizedBox(height: 2),
                Text(title,
                    style: AppText.heading(18, dark ? Colors.white : c.primary, ls: -0.09, h: 24 / 18)),
                const SizedBox(height: 2),
                Text(body,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.body(12, c.textSoft, h: 18 / 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}