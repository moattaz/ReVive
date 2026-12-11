import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/theme/risk_style.dart';
import '../../../../core/utils/date_labels.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../check_in/domain/entities/check_in_entry.dart';
import '../../domain/entities/history.dart';

const _featureNames = {
  'stress_level': 'Stress level',
  'anxiety_score': 'Anxiety score',
  'depression_score': 'Depression score',
  'exam_pressure': 'Exam pressure',
  'study_hours_per_day': 'Study hours / day',
  'sleep_hours': 'Sleep hours',
  'social_support': 'Social support',
  'financial_stress': 'Financial stress',
  'family_expectation': 'Family expectations',
  'physical_activity': 'Physical activity', // TODO(A2): add unit once documented
};

class AssessmentHistoryCard extends StatelessWidget {
  final AssessmentDetail a;
  const AssessmentHistoryCard({super.key, required this.a});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final st = RiskStyle.of(context, a.riskLevel);
    return AppCard(
      padding: EdgeInsets.zero,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: st.bg, borderRadius: BorderRadius.circular(10)),
            child: Icon(st.icon, size: 20, color: st.fg),
          ),
          title: Text('${a.riskLevel.label} risk',
              style: AppText.body(15, c.textPrimary, w: FontWeight.w600, ls: 0.1)),
          subtitle: Text(prettyDate(a.localDate),
              style: AppText.body(12, c.textSecondary, w: FontWeight.w500, ls: 0.24)),
          children: [
            for (final k in AssessmentDetail.featureKeys)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Expanded(child: Text(_featureNames[k]!, style: AppText.body(13, c.textSecondary))),
                    Text(a.features[k]!.toStringAsFixed(1),
                        style: AppText.body(13, c.textPrimary, w: FontWeight.w600)),
                  ],
                ),
              ),
            if (a.modelVersion != null) ...[
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Model v${a.modelVersion}',
                    style: AppText.body(11, c.hint, w: FontWeight.w500, ls: 0.33)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

IconData moodIcon(int mood) => switch (mood) {
  1 => Icons.sentiment_very_dissatisfied,
  2 => Icons.sentiment_dissatisfied,
  3 => Icons.sentiment_neutral,
  4 => Icons.sentiment_satisfied,
  _ => Icons.sentiment_very_satisfied,
};

class LogHistoryCard extends StatelessWidget {
  final DailyLog log;
  const LogHistoryCard({super.key, required this.log});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final e = log.entry;

    Widget chip(String t) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: dark ? c.chipBg : c.pill,
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Text(t,
          style: AppText.body(11, dark ? const Color(0xFFFDF1CC) : c.textSecondary,
              w: FontWeight.w500, ls: 0.33)),
    );

    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(moodIcon(e.mood), size: 24, color: dark ? const Color(0xFFFDF1CC) : c.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(prettyDate(log.localDate),
                    style: AppText.body(15, c.textPrimary, w: FontWeight.w600, ls: 0.1)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              chip('Sleep ${e.sleepHours.toStringAsFixed(1)} h'),
              chip('Study ${e.studyHours.toStringAsFixed(1)} h'),
              chip('Stress ${e.stressLevel.toStringAsFixed(1)}'),
              chip('${e.tasksCount} tasks'),
            ],
          ),
          if (e.notes.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(e.notes, style: AppText.body(13, c.textSecondary, h: 19 / 13)),
          ],
        ],
      ),
    );
  }
}