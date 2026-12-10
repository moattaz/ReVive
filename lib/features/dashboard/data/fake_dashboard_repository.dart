import '../domain/entities/dashboard_summary.dart';
import '../domain/repositories/dashboard_repository.dart';

class FakeDashboardRepository implements DashboardRepository {
  @override
  Future<DashboardSummary> fetchSummary() async {
    return const DashboardSummary(
      dateLabel: 'Wednesday, Oct 24',
      userName: 'Moataz',
      stageLabel: 'Stage 2: Chronic Fatigue Warning',
      riskScore: 64,
      levelLabel: 'Moderate Burnout',
      explanation:
      'Your high task load combined with sleep deficit over the last 4 days is elevating mental strain.',
      latencyLabel: 'Neuro-Recovery Latency',
      latencyValue: 'Elevated (+18%)',
      rings: [
        MetricRing(kind: RingKind.sleep, label: 'Sleep Rest', detail: '6.2 / 8.0 hrs', percentLabel: '78%', progress: 0.78),
        MetricRing(kind: RingKind.study, label: 'Study Pace', detail: '5.5 / 6.0 hrs', percentLabel: '92%', progress: 0.92),
        MetricRing(kind: RingKind.task, label: 'Task Load', detail: '8 / 6 tasks', percentLabel: '+33%', progress: 1.0, isAlert: true),
      ],
      interventions: [
        Intervention(
          tag: 'PACING',
          title: 'Evening Buffer Zone',
          body: 'Stop all study sessions by 9:30 PM tonight to allow cortisol normalization before sleep.',
          footerLabel: '9:30 PM Target',
          actionLabel: 'Set Reminder',
          highlighted: true,
        ),
        Intervention(
          tag: 'VAGUS NERVE',
          title: 'Micro-reset: Box Breathing',
          body: 'Engage in a 3-minute guided breath rhythm prior to your next heavy reading block.',
          footerLabel: '3 min • Gentle',
          actionLabel: 'Start',
        ),
      ],
      sanctuaryTag: 'Restorative Atmosphere',
      sanctuaryTitle: 'Mindful Study Space',
      sanctuaryBody: 'Lower ambient glare and introduce 5-minute pauses between assignments…',
    );
  }
}