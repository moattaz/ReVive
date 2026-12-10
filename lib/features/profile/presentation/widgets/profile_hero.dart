import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../domain/entities/profile_summary.dart';
import 'settings_kit.dart';

class ProfileHero extends StatelessWidget {
  final ProfileSummary p;
  final VoidCallback onStreakTap;
  const ProfileHero({super.key, required this.p, required this.onStreakTap});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    const gold = Color(0xFFFDF1CC);

    return Container(
      clipBehavior: Clip.antiAlias,
      width: double.infinity,
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.hairline),
        boxShadow: const [BoxShadow(color: Color(0x0D010736), offset: Offset(0, 4), blurRadius: 16, spreadRadius: -4)],
      ),
      child: Stack(
        children: [
          Positioned(
            left: -48,
            top: -48,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
              child: Container(
                width: 144,
                height: 144,
                decoration: BoxDecoration(
                  color: dark ? const Color(0x33FDF1CC) : const Color(0x73DAE2FF),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(17),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: c.background,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: dark ? const Color(0x4DFDF1CC) : const Color(0x26010736), width: 2),
                          ),
                          alignment: Alignment.center,
                          child: Text(p.initial,
                              style: AppText.heading(36, context.ink, ls: -0.72, h: 44 / 36)
                                  .copyWith(fontWeight: FontWeight.w700)),
                        ),
                        Positioned(
                          right: -4,
                          bottom: -4,
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: context.inkFill,
                              shape: BoxShape.circle,
                              border: Border.all(color: c.surface, width: 2),
                            ),
                            child: Icon(Icons.photo_camera_outlined, size: 12, color: context.onInkFill),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.name,
                              overflow: TextOverflow.ellipsis,
                              style: AppText.heading(24, context.ink, ls: -0.36, h: 32 / 24)
                                  .copyWith(fontWeight: FontWeight.w700)),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                            decoration: BoxDecoration(
                              color: context.inkFill,
                              borderRadius: BorderRadius.circular(9999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                      color: dark ? const Color(0xFF010736) : gold, shape: BoxShape.circle),
                                ),
                                const SizedBox(width: 4),
                                Text(p.role,
                                    style: AppText.body(11, context.onInkFill,
                                        w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(p.subtitle, style: AppText.body(14, c.textSecondary, h: 20 / 14)),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
                            decoration: BoxDecoration(
                              color: c.surfaceVariant,
                              borderRadius: BorderRadius.circular(9999),
                              border: Border.all(color: dark ? c.border : const Color(0xCCE3E2DF)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.school_outlined, size: 13, color: context.ink),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(p.university,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppText.body(11, context.ink, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(Icons.verified_user_outlined, size: 12, color: c.textSecondary),
                              const SizedBox(width: 4),
                              Text('Verified Academic ID',
                                  style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _Metric(label: 'Academic\nQuarter', value: p.quarter)),
                    const SizedBox(width: 8),
                    Expanded(child: _Metric(label: 'Burnout\nPhase', value: p.phase)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: GestureDetector(
                        onTap: onStreakTap,
                        child: _Metric(label: 'Streak\n', value: p.streak),
                      ),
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

class _Metric extends StatelessWidget {
  final String label, value;
  const _Metric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: c.surfaceVariant,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: context.isDark ? c.border : const Color(0xCCE3E2DF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
          const SizedBox(height: 2),
          Text(value, style: AppText.heading(18, context.ink, ls: -0.09, h: 24 / 18)),
        ],
      ),
    );
  }
}