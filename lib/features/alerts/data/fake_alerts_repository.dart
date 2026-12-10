import '../domain/entities/alerts_overview.dart';
import '../domain/repositories/alerts_repository.dart';

class FakeAlertsRepository implements AlertsRepository {
  @override
  Future<AlertsOverview> fetch() async => const AlertsOverview(
    updatedLabel: 'Updated today at 8:30 AM (Confidence 94%)',
    driftRatios: 2,
    items: [
      AlertItem(
        id: 'a1',
        severity: AlertSeverity.critical,
        tag: 'Threshold Drift • Critical',
        time: '2h ago',
        title: 'Study-to-Sleep Ratio Exceeded Target for 2 Days',
        body: [
          AlertSpan('Current ratio is '),
          AlertSpan('1.15', SpanStyle.bold),
          AlertSpan(' (Target < 0.85). In your student cohort, 2+ consecutive days above 1.10 correlates with a '),
          AlertSpan('42% higher risk', SpanStyle.danger),
          AlertSpan(' of acute exhaustion.'),
        ],
        strip: AlertStrip('Observed shift vs. Baseline', '+0.30 drift', danger: true),
        actions: [
          AlertAction('Adjust Schedule', ActionKind.filled),
          AlertAction('Dismiss', ActionKind.neutral, dismiss: true),
        ],
      ),
      AlertItem(
        id: 'a2',
        severity: AlertSeverity.moderate,
        tag: 'Task Density Warning • Moderate',
        time: '5h ago',
        title: 'Attentional Fragmentation Drift',
        body: [
          AlertSpan('Task switching reached '),
          AlertSpan('1.45 tasks/hr', SpanStyle.bold),
          AlertSpan('. Cognitive recovery latency elevated by 18% during late-afternoon focus blocks.'),
        ],
        actions: [AlertAction('Activate Pomodoro Lock', ActionKind.tonal)],
      ),
      AlertItem(
        id: 'a3',
        severity: AlertSeverity.positive,
        tag: 'Positive Protective Buffer',
        time: 'Yesterday',
        title: 'Social Connection Goal Met',
        body: [
          AlertSpan(
              'Study group interaction logged yesterday helped reduce cortisol elevation and buffered evening recovery scores by +14 points.'),
        ],
        strip: AlertStrip('Protective impact: Strong buffer', 'Stabilized'),
      ),
    ],
  );

  @override
  Future<AlertsOverview> recalibrate(AlertsOverview current) async {
    await Future.delayed(const Duration(milliseconds: 900));
    return current.copyWith(updatedLabel: 'Updated just now (Confidence 94%)');
  }
}