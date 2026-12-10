import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';

class DiagnosticCard extends StatelessWidget {
  final int driftRatios;
  final String updatedLabel;
  final bool loading;
  final VoidCallback onRecalibrate;

  const DiagnosticCard({
    super.key,
    required this.driftRatios,
    required this.updatedLabel,
    required this.loading,
    required this.onRecalibrate,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    const gold = Color(0xFFFDF1CC);

    final btnBg = dark ? gold : c.primary;
    final btnFg = dark ? const Color(0xFF010736) : Colors.white;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: dark ? c.surface : c.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
        border: dark ? Border.all(color: c.border) : null,
        boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 2)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: dark ? c.chipBg : c.primary,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.manage_search, size: 20, color: dark ? gold : Colors.white),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('DIAGNOSTIC OVERVIEW',
                        style: AppText.body(11, c.link, w: FontWeight.w500, ls: 0.55, h: 14 / 11)),
                    const SizedBox(height: 2),
                    Text('AI Risk Assessment Status',
                        style: AppText.heading(18, c.textPrimary, ls: -0.09, h: 24 / 18)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: dark ? const Color(0x26FDF1CC) : const Color(0xFFEEE2BE),
                  borderRadius: BorderRadius.circular(9999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.show_chart, size: 12, color: dark ? gold : const Color(0xFF211B05)),
                    const SizedBox(width: 4),
                    Text('Drift Detected\nin $driftRatios Ratios',
                        style: AppText.body(11, dark ? gold : const Color(0xFF211B05),
                            w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Your recent sleep and study rhythm have drifted from your Stage 2 stabilization trajectory. Recalibration updates your protective daily limits.',
            style: AppText.body(14, c.textSecondary, h: 22.75 / 14),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: loading ? null : onRecalibrate,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: btnBg,
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 1)],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (loading)
                    SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2, color: btnFg))
                  else
                    Icon(Icons.sync, size: 15, color: btnFg),
                  const SizedBox(width: 8),
                  Text('Re-run Prediction & Recalibrate',
                      style: AppText.body(14, btnFg, w: FontWeight.w600, ls: 0.14, h: 20 / 14)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.history, size: 12, color: c.hint),
              const SizedBox(width: 6),
              Flexible(
                child: Text(updatedLabel,
                    textAlign: TextAlign.center,
                    style: AppText.body(11, c.hint, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}