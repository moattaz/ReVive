import '../domain/entities/progress_summary.dart';
import '../domain/repositories/progress_repository.dart';

class FakeProgressRepository implements ProgressRepository {
  @override
  Future<ProgressSummary> fetch(int rangeIndex) async => const ProgressSummary(
    index: 64,
    stageLabel: '(Stage 2: Chronic Fatigue)',
    deltaLabel: '↓ 4 pts from last week',
    trend: [
      TrendPoint('Mon', 52.9),
      TrendPoint('Tue', 57.6),
      TrendPoint('Wed', 64.0, note: 'Peak Midterm Exam Prep'),
      TrendPoint('Thu', 63.1),
      TrendPoint('Fri', 65.2),
      TrendPoint('Sat', 60.5),
      TrendPoint('Sun', 59.9),
    ],
    selectedDay: 2,
    avgStudy: '6.8',
    avgSleep: '5.8',
    ratio: '1.17',
    bars: [
      WeekBar('M', 0.44),
      WeekBar('T', 0.51),
      WeekBar('W', 0.69),
      WeekBar('T', 0.61),
      WeekBar('F', 0.51),
      WeekBar('S', 0.37),
      WeekBar('S', 0.38),
    ],
    highlightBar: 2,
    balanceInsight: [
      TextSegment('Sleep dropped by '),
      TextSegment('1.2 hrs', bold: true),
      TextSegment(' mid-week during the assignment deadline window.'),
    ],
    adherencePercent: 72,
    adherenceText: [
      TextSegment('Days with completed evening buffer zones showed '),
      TextSegment('22% faster', bold: true),
      TextSegment(' morning cognitive recovery.'),
    ],
    microHabit: '15m Low-Stim Winddown →',
    milestones: [
      Milestone('Oct 22 • 8:30 AM', 'Completed 3-day Sleep Regularity Streak',
          'Wake-up variance under 20 mins across exams.',
          gold: true),
      Milestone('Oct 19 • 6:15 PM', 'Reduced task fragmentation by 25%',
          'Grouped study sprints into continuous 50m intervals.'),
    ],
  );
}