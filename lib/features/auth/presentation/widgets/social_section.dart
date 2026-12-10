import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/social_button.dart';

class SocialSection extends StatelessWidget {
  const SocialSection({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              Expanded(child: Divider(color: c.divider, height: 1)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text('or continue with',
                    style: AppText.body(11, c.textMuted, w: FontWeight.w500, ls: 0.33)),
              ),
              Expanded(child: Divider(color: c.divider, height: 1)),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SocialButton(
          label: 'Continue with Google',
          icon: Text('G',
              style: AppText.body(16, const Color(0xFF4285F4), w: FontWeight.w700)),
          onPressed: () {},
        ),
        const SizedBox(height: 8),
        SocialButton(
          label: 'Continue with Apple',
          icon: Icon(Icons.apple, size: 20, color: c.textPrimary),
          onPressed: () {},
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.spa_outlined, size: 13, color: c.textMuted),
            const SizedBox(width: 4),
            Text('Screening tool only, not a medical diagnosis',
                style: AppText.body(12, c.textMuted, h: 18 / 12)),
          ],
        ),
      ],
    );
  }
}