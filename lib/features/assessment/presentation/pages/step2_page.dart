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
import '../widgets/segmented_choice.dart';

class Step2Page extends ConsumerStatefulWidget {
  const Step2Page({super.key});

  @override
  ConsumerState<Step2Page> createState() => _Step2PageState();
}

class _Step2PageState extends ConsumerState<Step2Page> {
  bool _loading = false;

  static const _stressLabels = ['Low', 'Moderate', 'High', 'Severe'];
  static const _workLabels = ['Light', 'Balanced', 'Heavy', 'Intense'];

  int _idx(double v, int n) => (v * n).floor().clamp(0, n - 1);
  double _center(int i, int n) => (i + 0.5) / n;

  Future<void> _submit() async {
    setState(() => _loading = true);
    await ref.read(assessmentProvider.notifier).submit();
    if (!mounted) return;
    setState(() => _loading = false);
    context.go(Routes.dashboard); // later: result / explainability screen
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final s = ref.watch(assessmentProvider);
    final n = ref.read(assessmentProvider.notifier);
    final stressIdx = _idx(s.stress, 4);
    final workIdx = _idx(s.workload, 4);

    return Scaffold(
      appBar: AssessmentTopBar(onBack: () => context.pop()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ProgressHeader(step: 2, stepTitle: 'Stress & Well-being'),
            const SizedBox(height: 24),
            Text('How are things feeling right now?',
                style: AppText.heading(24, c.textPrimary, ls: -0.36, h: 32 / 24)),
            const SizedBox(height: 4),
            Text('Your honest check-in helps ReVive tailor your burnout forecast and daily recovery plan.',
                style: AppText.body(14, c.textSecondary, h: 20 / 14)),
            const SizedBox(height: 24),
            MetricCard(
              icon: Icons.spa_outlined,
              iconTone: Tone.gold,
              badgeTone: Tone.blue,
              title: 'Stress Level',
              subtitle: 'Current mental & physical tension',
              badge: _stressLabels[stressIdx],
              child: Column(
                children: [
                  SegmentedChoice(
                    labels: _stressLabels,
                    selected: stressIdx,
                    onChanged: (i) => n.setStress(_center(i, 4)),
                  ),
                  const SizedBox(height: 16),
                  LabeledSlider(
                    value: s.stress,
                    min: 0,
                    max: 1,
                    onChanged: n.setStress,
                    labels: const ['Calm', 'Overwhelmed'],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            MetricCard(
              icon: Icons.menu_book_outlined,
              iconTone: Tone.blue,
              badgeTone: Tone.blue,
              title: 'Workload Pressure',
              subtitle: 'Deadlines, classes & study load',
              badge: _workLabels[workIdx],
              child: Column(
                children: [
                  SegmentedChoice(
                    labels: _workLabels,
                    selected: workIdx,
                    onChanged: (i) => n.setWorkload(_center(i, 4)),
                  ),
                  const SizedBox(height: 16),
                  LabeledSlider(
                    value: s.workload,
                    min: 0,
                    max: 1,
                    onChanged: n.setWorkload,
                    labels: const ['Manageable', 'At capacity'],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            MetricCard(
              icon: Icons.groups_outlined,
              iconTone: Tone.indigo,
              badgeTone: Tone.gold,
              title: 'Support System',
              subtitle: 'Friends, family & campus network',
              badge: '${s.support} / 5',
              child: Column(
                children: [
                  SegmentedChoice(
                    large: true,
                    labels: const ['1', '2', '3', '4', '5'],
                    selected: s.support - 1,
                    onChanged: (i) => n.setSupport(i + 1),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Weak',
                            style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                        Text('Strong',
                            style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            AssessmentCta(
              label: 'Predict My Burnout Level',
              height: 56,
              loading: _loading,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}