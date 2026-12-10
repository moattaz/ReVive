import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/theme/risk_palette.dart';
import '../../../../core/widgets/app_card.dart';

class MetricShell extends StatelessWidget {
  final String title;
  final String? hint;
  final bool info;
  final String value;
  final String status;
  final IconData statusIcon;
  final bool alert;
  final String optimal;
  final List<Widget> children;

  const MetricShell({
    super.key,
    required this.title,
    required this.value,
    required this.status,
    required this.statusIcon,
    required this.optimal,
    required this.children,
    this.hint,
    this.info = false,
    this.alert = true,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final p = RiskPalette.of(context);
    final big = context.isDark ? Colors.white : c.primary;
    final statusColor = alert ? p.risk : p.ok;

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(title, style: AppText.body(12, c.textSecondary, w: FontWeight.w500, ls: 0.24, h: 16 / 12)),
                        if (hint != null) ...[
                          const SizedBox(width: 6),
                          Text(hint!, style: AppText.body(11, c.hint, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                        ],
                        if (info) ...[
                          const SizedBox(width: 6),
                          Icon(Icons.info_outline, size: 14, color: c.hint),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Text(value,
                            style: AppText.heading(28, big, ls: -0.56, h: 36 / 28)
                                .copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(width: 8),
                        Icon(statusIcon, size: 12, color: statusColor),
                        const SizedBox(width: 2),
                        Text(status,
                            style: AppText.body(11, statusColor, w: FontWeight.w600, ls: 0.33, h: 14 / 11)),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('Optimal Target',
                      style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                  const SizedBox(height: 2),
                  Text(optimal,
                      style: AppText.body(12, context.isDark ? const Color(0xFFFDF1CC) : c.primary,
                          w: FontWeight.w600, ls: 0.24, h: 16 / 12)),
                ],
              ),
            ],
          ),
          for (final w in children) ...[const SizedBox(height: 12), w],
        ],
      ),
    );
  }
}

class StatusStrip extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool danger;
  const StatusStrip({super.key, required this.icon, required this.text, this.danger = true});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final p = RiskPalette.of(context);
    final fg = danger ? p.riskStripFg : (context.isDark ? const Color(0xFFFDF1CC) : c.primary);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: danger ? p.riskStrip : p.neutralStrip,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 15, color: fg),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: AppText.body(11, fg, w: FontWeight.w500, ls: 0.33, h: 14 / 11))),
        ],
      ),
    );
  }
}

class RationaleBox extends StatelessWidget {
  final IconData icon;
  final String body;
  const RationaleBox({super.key, required this.icon, required this.body});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final p = RiskPalette.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: p.inset,
        borderRadius: BorderRadius.circular(8),
        border: context.isDark ? Border.all(color: c.border) : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 15, color: c.link),
          const SizedBox(width: 10),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                      text: 'Clinical Rationale:',
                      style: AppText.body(12, c.textPrimary, w: FontWeight.w600, h: 18 / 12)),
                  TextSpan(text: ' $body', style: AppText.body(12, c.textSecondary, h: 18 / 12)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}