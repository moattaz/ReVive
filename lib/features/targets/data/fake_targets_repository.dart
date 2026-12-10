import '../domain/entities/targets_summary.dart';
import '../domain/repositories/targets_repository.dart';

class FakeTargetsRepository implements TargetsRepository {
  @override
  Future<TargetsSummary> fetch(int rangeIndex) async => const TargetsSummary(
    offTarget: 3,
    pValue: 'P-Value 0.02',
    bannerTitle: 'Predicted Time to Baseline: 4 to 6 days',
    bannerBody: 'Based on sleep regularity adjustments and study hour pacing recommendations.',
    peerBody:
    'Your metrics match graduate students during midterm testing weeks. Applying two 20-minute daily cognitive resets restores 82% of sleep-to-study ratio imbalance within 5 days.',
    studySleep: StudySleepMetric(
      value: '1.15',
      status: 'Overstressed',
      optimal: '0.70 – 0.85',
      low: '0.40 (Restful)',
      mid: '0.75 Baseline',
      high: '1.40 (Critical)',
      alert: 'High Strain • 35% above target zone',
      rationale:
      'When study hours surpass total sleep, rapid eye movement memory consolidation drops by 40%, elevating daytime anxiety.',
      zoneStart: 0.46,
      zoneEnd: 0.62,
      fill: 0.76,
      marker: 0.77,
    ),
    taskDensity: TaskDensityMetric(
      value: '1.45',
      status: 'Fragmented',
      optimal: '0.50 – 0.80',
      currentLabel: '1.45 tasks/hr',
      targetLabel: '0.65 avg/hr',
      alert: 'Context Switching Risk • High Attentional Drift',
      rationale:
      'High task turnover indicates multitasking rather than deep cognitive flow, producing 2.3x more mental fatigue.',
      currentFill: 0.82,
      targetFill: 0.44,
    ),
    recovery: RecoveryMetric(
      value: '18%',
      status: 'Low Reserve',
      optimal: '30% – 45%',
      ringNumber: '18',
      headline: 'Depleted Buffer',
      description: 'Free unstructured rest time available between academic obligations.',
      actionLabel: 'Add 25m Safe Block',
      ringProgress: 0.3,
    ),
    sleepRegularity: SleepRegularityMetric(
      value: '76%',
      status: 'Moderate',
      optimal: '85%+',
      variance: 'Variance ±42m',
      footerLeft: 'Bedtime drift contained',
      footerRight: 'Goal: 85% by Sunday',
      points: [0.35, 0.55, 0.5, 0.7, 0.5, 0.6, 0.75],
    ),
  );
}