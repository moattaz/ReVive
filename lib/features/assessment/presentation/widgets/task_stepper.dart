import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';

class TaskStepper extends StatelessWidget {
  final int value;
  final VoidCallback onMinus;
  final VoidCallback onPlus;
  const TaskStepper({super.key, required this.value, required this.onMinus, required this.onPlus});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final big = dark ? Colors.white : c.primary;

    Widget btn(IconData i, VoidCallback f, {required bool filled}) => GestureDetector(
      onTap: f,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: filled ? (dark ? const Color(0xFFFDF1CC) : c.primary) : c.surface,
          border: !filled && dark ? Border.all(color: c.border) : null,
          boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 1)],
        ),
        child: Icon(i,
            size: 16,
            color: filled ? (dark ? const Color(0xFF010736) : Colors.white) : c.textPrimary),
      ),
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: dark ? c.background : c.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
        border: dark ? Border.all(color: c.border) : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          btn(Icons.remove, onMinus, filled: false),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('$value',
                  style: AppText.heading(28, big, ls: -0.56, h: 36 / 28).copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(width: 4),
              Text('tasks', style: AppText.body(14, c.textSecondary, w: FontWeight.w600, ls: 0.14)),
            ],
          ),
          btn(Icons.add, onPlus, filled: true),
        ],
      ),
    );
  }
}