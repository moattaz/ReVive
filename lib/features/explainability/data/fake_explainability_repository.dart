import '../domain/entities/explainability_summary.dart';
import '../domain/repositories/explainability_repository.dart';

class FakeExplainabilityRepository implements ExplainabilityRepository {
  @override
  Future<ExplainabilitySummary> fetch() async => const ExplainabilitySummary(
    index: 64,
    riskLabel: 'Moderate Risk',
    confidence: 94,
    amplifiersPct: 75,
    bufferPct: 12,
    factors: [
      ShapFactor(
        icon: FactorIcon.sleep,
        title: 'Sleep Deficit',
        category: 'Biological Rhythm',
        deltaLabel: '+35% risk',
        share: 0.75,
        description: [
          RichPart('Averaging '),
          RichPart('5.8 hrs', bold: true),
          RichPart(' vs your 7.5 hr baseline is the single largest burnout amplifier.'),
        ],
      ),
      ShapFactor(
        icon: FactorIcon.tasks,
        title: 'High Task Switching',
        category: 'Cognitive Load',
        deltaLabel: '+25% risk',
        share: 0.55,
        description: [
          RichPart('Juggling '),
          RichPart('8+ fragmented assignments', bold: true),
          RichPart(' per day created severe cognitive switching fatigue.'),
        ],
      ),
      ShapFactor(
        icon: FactorIcon.study,
        title: 'Continuous Study Spans',
        category: 'Rest Recovery',
        deltaLabel: '+15% risk',
        share: 0.35,
        description: [
          RichPart('Study sessions exceeding '),
          RichPart('3.5 hrs without breaks', bold: true),
          RichPart(' reduced recovery efficiency.'),
        ],
      ),
      ShapFactor(
        icon: FactorIcon.social,
        title: 'Supportive Social Network',
        category: 'Protective Factor',
        deltaLabel: '-12% buffer',
        share: 0.28,
        protective: true,
        description: [
          RichPart('Consistent interaction with study groups helped '),
          RichPart('buffer emotional exhaustion', bold: true),
          RichPart('.'),
        ],
      ),
    ],
    takeawayLead: 'Restoring ',
    takeawayKey: '45 minutes of sleep',
    takeawayRest: ' tonight will reduce your predicted risk score by 14 points.',
    takeawayBody:
    'This single behavioral shift moves your predicted status out of the danger bracket before your Thursday deadline.',
  );
}