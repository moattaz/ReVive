import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';

class ProgressStatusBar extends StatelessWidget {
  final int completed;
  final int total;
  final int percent;
  const ProgressStatusBar({super.key, required this.completed, required this.total, required this.percent});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    const gold = Color(0xFFFDF1CC);

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: dark ? c.surface.withValues(alpha: 0.95) : const Color(0xF2FFFFFF),
            borderRadius: BorderRadius.circular(12),
            border: dark ? Border.all(color: c.border) : null,
            boxShadow: const [
              BoxShadow(color: Color(0x1A000000), offset: Offset(0, 10), blurRadius: 15, spreadRadius: -3),
              BoxShadow(color: Color(0x1A000000), offset: Offset(0, 4), blurRadius: 6, spreadRadius: -4),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: dark ? c.chipBg : const Color(0xFFDAE2FF),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.task_alt, size: 16, color: dark ? gold : c.primary),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('$completed of $total guidelines completed',
                            style: AppText.body(14, c.textPrimary, w: FontWeight.w600, ls: 0.14, h: 20 / 14)),
                        Text('$percent% Recovery Boost',
                            style: AppText.body(11, c.link, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                      ],
                    ),
                  ),
                  Text('$percent%', style: AppText.heading(18, dark ? gold : c.primary, ls: -0.09, h: 24 / 18)),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                height: 8,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: dark ? c.chipBg : const Color(0xFFEFEEEA),
                  borderRadius: BorderRadius.circular(9999),
                ),
                alignment: Alignment.centerLeft,
                child: AnimatedFractionallySizedBox(
                  duration: const Duration(milliseconds: 250),
                  widthFactor: (percent / 100).clamp(0.0, 1.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: dark ? gold : c.primary,
                      borderRadius: BorderRadius.circular(9999),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}