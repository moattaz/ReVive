import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/theme/risk_palette.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/alerts_overview.dart';

class AlertCard extends StatelessWidget {
  final AlertItem a;
  final VoidCallback onDismiss;
  const AlertCard({super.key, required this.a, required this.onDismiss});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final p = RiskPalette.of(context);
    const gold = Color(0xFFFDF1CC);

    // per-severity styling
    late Color tagBg, tagFg, iconBg, iconFg;
    late Widget tagLead;
    late IconData boxIcon;
    switch (a.severity) {
      case AlertSeverity.critical:
        tagBg = dark ? const Color(0x26FF8A8A) : const Color(0xFFFFDAD6);
        tagFg = dark ? const Color(0xFFFF8A8A) : const Color(0xFF93000A);
        iconBg = tagBg;
        iconFg = p.risk;
        boxIcon = Icons.bedtime_outlined;
        tagLead = Container(width: 6, height: 6, decoration: BoxDecoration(color: p.risk, shape: BoxShape.circle));
      case AlertSeverity.moderate:
        tagBg = dark ? c.chipBg : const Color(0xFFDAE2FF);
        tagFg = dark ? gold : const Color(0xFF001946);
        iconBg = dark ? c.chipBg : const Color(0xFFA5BDFE);
        iconFg = dark ? gold : const Color(0xFF001946);
        boxIcon = Icons.view_agenda_outlined;
        tagLead = Icon(Icons.layers_outlined, size: 11, color: tagFg);
      case AlertSeverity.positive:
        tagBg = dark ? const Color(0x26FDF1CC) : const Color(0xFFEEE2BE);
        tagFg = dark ? gold : const Color(0xFF211B05);
        iconBg = tagBg;
        iconFg = dark ? gold : c.primary;
        boxIcon = Icons.groups_outlined;
        tagLead = Icon(Icons.shield_outlined, size: 11, color: tagFg);
    }

    TextSpan span(AlertSpan s) => switch (s.style) {
      SpanStyle.plain => TextSpan(text: s.text, style: AppText.body(14, c.textSecondary, h: 22.75 / 14)),
      SpanStyle.bold => TextSpan(
          text: s.text,
          style: AppText.body(14, c.textPrimary, w: FontWeight.w600, h: 22.75 / 14)),
      SpanStyle.danger => TextSpan(
          text: s.text, style: AppText.body(14, p.risk, w: FontWeight.w500, h: 22.75 / 14)),
    };

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: tagBg, borderRadius: BorderRadius.circular(9999)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      tagLead,
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(a.tag,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.body(11, tagFg, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(a.time, style: AppText.body(11, c.hint, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                margin: const EdgeInsets.only(top: 2),
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(8)),
                child: Icon(boxIcon, size: 18, color: iconFg),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(a.title, style: AppText.heading(18, c.textPrimary, ls: -0.09, h: 24 / 18)),
                    const SizedBox(height: 3),
                    Text.rich(TextSpan(children: a.body.map(span).toList())),
                  ],
                ),
              ),
            ],
          ),
          if (a.strip != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: p.inset,
                borderRadius: BorderRadius.circular(8),
                border: dark ? Border.all(color: c.border) : null,
              ),
              child: Row(
                children: [
                  Icon(a.strip!.danger ? Icons.trending_up : Icons.favorite_border,
                      size: 15, color: c.textSecondary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(a.strip!.label,
                        style: AppText.body(a.strip!.danger ? 12 : 11, c.textSecondary,
                            w: FontWeight.w500, ls: a.strip!.danger ? 0.24 : 0.33)),
                  ),
                  Text(a.strip!.value,
                      style: a.strip!.danger
                          ? AppText.body(14, p.risk, w: FontWeight.w600, ls: 0.14)
                          : AppText.body(11, c.link, w: FontWeight.w600, ls: 0.33)),
                ],
              ),
            ),
          ],
          if (a.actions.isNotEmpty) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                for (var i = 0; i < a.actions.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(child: _ActionButton(action: a.actions[i], onDismiss: onDismiss)),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final AlertAction action;
  final VoidCallback onDismiss;
  const _ActionButton({required this.action, required this.onDismiss});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    const gold = Color(0xFFFDF1CC);

    final (bg, fg) = switch (action.kind) {
      ActionKind.filled => (dark ? gold : c.primary, dark ? const Color(0xFF010736) : Colors.white),
      ActionKind.neutral => (dark ? c.chipBg : c.pill, dark ? gold : c.textSecondary),
      ActionKind.tonal => (dark ? c.chipBg : const Color(0xFFDAE2FF), dark ? gold : const Color(0xFF001946)),
    };

    return GestureDetector(
      onTap: action.dismiss ? onDismiss : () {}, // TODO: wire real actions
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (action.kind == ActionKind.tonal) ...[
              Icon(Icons.timer_outlined, size: 15, color: fg),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(action.label,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body(12, fg, w: FontWeight.w500, ls: 0.24, h: 16 / 12)),
            ),
          ],
        ),
      ),
    );
  }
}