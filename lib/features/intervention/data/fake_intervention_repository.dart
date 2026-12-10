import '../domain/entities/guideline.dart';
import '../domain/repositories/intervention_repository.dart';

class FakeInterventionRepository implements InterventionRepository {
  @override
  Future<List<Guideline>> fetchGuidelines() async => const [
    Guideline(
      id: 'g1',
      category: GuidelineCategory.sleep,
      tone: GuidelineTone.gold,
      tag: 'Priority 1 • Sleep Impact +35%',
      title: 'Implement 45-min Digital Wind-Down',
      description: 'Dim overhead lights and park screens at 10:15 PM to restore deep sleep cycles.',
      meta: ['45 mins', 'Tonight'],
      actionLabel: 'Smart Alarm',
    ),
    Guideline(
      id: 'g2',
      category: GuidelineCategory.pacing,
      tone: GuidelineTone.blue,
      tag: 'Priority 2 • Task Ratio +25%',
      title: 'Cap Daily Deep Tasks at 5',
      description: 'Delegate or defer non-urgent reading tasks. Move 2 tasks to Thursday.',
      meta: ['All Day', 'Pacing'],
      actionLabel: 'View Queue',
    ),
    Guideline(
      id: 'g3',
      category: GuidelineCategory.pacing,
      tone: GuidelineTone.grey,
      tag: 'Priority 3 • Study Load +15%',
      title: 'Pomodoro Energy Delimiter (50/10)',
      description: 'Take a strict 10-minute eyes-off-screen break after every 50-minute study sprint.',
      meta: ['10 mins', 'During study'],
      completed: true,
      completedAt: 'Completed 2:40 PM',
    ),
    Guideline(
      id: 'g4',
      category: GuidelineCategory.rest,
      tone: GuidelineTone.blue,
      tag: 'Rest & Buffer',
      title: '15-Min Daylight Walk with a Friend',
      description: 'Leverages your strong support network to dissipate cortisol.',
      meta: ['15 mins', 'Afternoon'],
      completed: true,
      completedAt: 'Completed 4:15 PM',
    ),
    Guideline(
      id: 'g5',
      category: GuidelineCategory.sleep,
      tone: GuidelineTone.gold,
      tag: 'Stage 2 Buffer • Circadian',
      title: 'Caffeine Cut-off at 2:00 PM',
      description: 'Eliminates lingering adenosine receptor blockage before evening sleep drive.',
      meta: ['Habit', 'Daily'],
      actionLabel: 'Log Cup',
    ),
  ];
}