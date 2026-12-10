import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../providers/assessment_provider.dart';
import '../widgets/assessment_cta.dart';
import '../widgets/assessment_top_bar.dart';
import '../widgets/labeled_slider.dart';
import '../widgets/metric_card.dart';
import '../widgets/progress_header.dart';
import '../widgets/task_stepper.dart';
import '../widgets/value_readout.dart';

class Step1Page extends ConsumerWidget {
  const Step1Page({super.key});

  String _studyBadge(double h) => h < 4 ? 'Light' : (h <= 8 ? 'Balanced' : 'Intense');
  String _sleepBadge(double h) => h < 6 ? 'Deficit' : (h <= 9 ? 'Restorative' : 'Long');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final s = ref.watch(assessmentProvider);
    final n = ref.read(assessmentProvider.notifier);

    return Scaffold(
      appBar: AssessmentTopBar(
        onBack: () => context.canPop() ? context.pop() : context.go(Routes.auth),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          children: [
            const ProgressHeader(step: 1, stepTitle: 'Daily Rhythm'),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Share your typical day so we can tailor your burnout check-in.',
                  style: AppText.body(14, c.textSecondary, h: 20 / 14)),
            ),
            const SizedBox(height: 24),
            MetricCard(
              roundedSquareIcon: true,
              icon: Icons.menu_book_outlined,
              iconTone: Tone.blue,
              badgeTone: Tone.gold,
              title: 'Daily Study Hours',
              subtitle: 'Classes, reading & deep work',
              badge: _studyBadge(s.studyHours),
              child: Column(
                children: [
                  ValueReadout(value: s.studyHours.toStringAsFixed(1), unit: 'hrs', range: '0 – 14 hrs'),
                  const SizedBox(height: 12),
                  LabeledSlider(
                    value: s.studyHours,
                    min: 0,
                    max: 14,
                    divisions: 28,
                    onChanged: n.setStudy,
                    labels: const ['Light', 'Moderate', 'Intense'],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            MetricCard(
              roundedSquareIcon: true,
              icon: Icons.bedtime_outlined,
              iconTone: Tone.indigo,
              badgeTone: Tone.blue,
              title: 'Daily Sleep Hours',
              subtitle: 'Average rest per night',
              badge: _sleepBadge(s.sleepHours),
              child: Column(
                children: [
                  ValueReadout(value: s.sleepHours.toStringAsFixed(1), unit: 'hrs', range: '3 – 11 hrs'),
                  const SizedBox(height: 12),
                  LabeledSlider(
                    value: s.sleepHours,
                    min: 3,
                    max: 11,
                    divisions: 16,
                    onChanged: n.setSleep,
                    labels: const ['3 hrs', '7 hrs', '11 hrs'],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            MetricCard(
              roundedSquareIcon: true,
              icon: Icons.checklist_rounded,
              iconTone: Tone.gold,
              badgeTone: Tone.gold,
              title: 'Daily Number of Tasks',
              subtitle: 'Assignments, errands & commitments',
              badge: '${s.tasks}',
              child: TaskStepper(
                value: s.tasks,
                onMinus: () => n.setTasks(s.tasks - 1),
                onPlus: () => n.setTasks(s.tasks + 1),
              ),
            ),
            const SizedBox(height: 32),
            AssessmentCta(label: 'Continue', onPressed: () => context.push(Routes.assessmentStep2)),
          ],
        ),
      ),
    );
  }
}