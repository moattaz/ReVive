import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';

class SupportCard extends StatelessWidget {
  const SupportCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    const gold = Color(0xFFFDF1CC);

    final bg = dark ? c.surface : const Color(0xFFEEE2BE);
    final title = dark ? Colors.white : const Color(0xFF211B05);
    final body = dark ? c.textSoft : const Color(0xFF4E472C);
    final foot = dark ? c.textSoft : const Color(0xFF4E472C);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: dark ? Border.all(color: const Color(0x66FDF1CC)) : null,
        boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 1)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(
                    color: dark ? c.chipBg : Colors.white,
                    borderRadius: BorderRadius.circular(9999),
                    boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 1)],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.local_hospital_outlined, size: 11, color: dark ? gold : const Color(0xFF211B05)),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text('Academic & Mental Health Support',
                            overflow: TextOverflow.ellipsis,
                            style: AppText.body(11, dark ? gold : const Color(0xFF211B05),
                                w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.lock_outline, size: 14, color: body),
            ],
          ),
          const SizedBox(height: 8),
          Text('Need Immediate Support?', style: AppText.heading(18, title, ls: -0.09, h: 24 / 18)),
          const SizedBox(height: 3),
          Text(
            'If workload pressure feels unmanageable, connect confidentially with campus academic advising or university counseling services.',
            style: AppText.body(14, body, h: 22.75 / 14),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {}, // TODO: open campus advising link
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: dark ? gold : c.primary,
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 1)],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.support_agent, size: 17, color: dark ? const Color(0xFF010736) : Colors.white),
                  const SizedBox(width: 8),
                  Text('Connect with Campus Advising',
                      style: AppText.body(14, dark ? const Color(0xFF010736) : Colors.white,
                          w: FontWeight.w600, ls: 0.14, h: 20 / 14)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.chat_bubble_outline, size: 12, color: foot),
              const SizedBox(width: 6),
              Flexible(
                child: Text('Crisis text line available 24/7 • Free & Anonymous',
                    textAlign: TextAlign.center,
                    style: AppText.body(11, foot, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}