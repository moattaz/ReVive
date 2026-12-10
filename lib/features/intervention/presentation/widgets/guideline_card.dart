import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/guideline.dart';

class GuidelineCard extends StatelessWidget {
  final Guideline g;
  final VoidCallback onToggle;
  const GuidelineCard({super.key, required this.g, required this.onToggle});

  static const _metaIcons = <String, IconData>{
    '45 mins': Icons.timer_outlined,
    'Tonight': Icons.nightlight_outlined,
    'All Day': Icons.all_inclusive,
    'Pacing': Icons.speed,
    '10 mins': Icons.hourglass_bottom,
    'During study': Icons.menu_book_outlined,
    '15 mins': Icons.bolt,
    'Afternoon': Icons.wb_sunny_outlined,
    'Habit': Icons.repeat,
    'Daily': Icons.schedule,
  };

  IconData _actionIcon(String a) => switch (a) {
    'Smart Alarm' => Icons.arrow_forward,
    'View Queue' => Icons.low_priority,
    _ => Icons.add_circle_outline,
  };

  (Color, Color) _tag(BuildContext context) {
    final c = context.colors;
    if (context.isDark) {
      return switch (g.tone) {
        GuidelineTone.gold => (const Color(0xFFFDF1CC), const Color(0xFF010736)),
        GuidelineTone.blue => (c.chipBg, const Color(0xFFFDF1CC)),
        GuidelineTone.grey => (const Color(0x99203A72), c.textSecondary),
      };
    }
    return switch (g.tone) {
      GuidelineTone.gold => (const Color(0xFFEEE2BE), const Color(0xFF211B05)),
      GuidelineTone.blue => (const Color(0xFFDAE2FF), const Color(0xFF001946)),
      GuidelineTone.grey => (c.pill, c.textPrimary),
    };
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final done = g.completed;
    final (tagBg, tagFg) = _tag(context);

    final titleStyle = AppText.heading(18, done ? c.hint : c.textPrimary, ls: -0.09, h: 24.75 / 18)
        .copyWith(decoration: done ? TextDecoration.lineThrough : null);

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onToggle,
            child: Container(
              width: 24,
              height: 24,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done
                    ? (dark ? const Color(0xFFFDF1CC) : c.primary)
                    : (dark ? c.chipBg : c.pill),
              ),
              child: done
                  ? Icon(Icons.check, size: 14, color: dark ? const Color(0xFF010736) : Colors.white)
                  : null,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: tagBg, borderRadius: BorderRadius.circular(9999)),
                  child: Text(g.tag,
                      style: AppText.body(11, tagFg, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                ),
                const SizedBox(height: 6),
                Text(g.title, style: titleStyle),
                const SizedBox(height: 4),
                Opacity(
                  opacity: done ? 0.6 : 1,
                  child: Text(g.description,
                      style: AppText.body(12, c.textSecondary, h: 19.5 / 12)),
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [for (final m in g.meta) _MetaChip(label: m, icon: _metaIcons[m] ?? Icons.circle)],
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (done && g.completedAt != null)
                      Text(g.completedAt!,
                          style: AppText.body(11, c.link, w: FontWeight.w500, ls: 0.33, h: 14 / 11))
                    else if (g.actionLabel != null)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(g.actionLabel!,
                              style: AppText.body(11, c.link, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                          const SizedBox(width: 4),
                          Icon(_actionIcon(g.actionLabel!), size: 11, color: c.link),
                        ],
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  final String label;
  final IconData icon;
  const _MetaChip({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: dark ? c.surfaceVariant : c.surfaceVariant,
        borderRadius: BorderRadius.circular(8),
        border: dark ? Border.all(color: c.border) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: c.textSecondary),
          const SizedBox(width: 4),
          Text(label, style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
        ],
      ),
    );
  }
}