enum FactorIcon { sleep, tasks, study, social }

class RichPart {
  final String text;
  final bool bold;
  const RichPart(this.text, {this.bold = false});
}

class ShapFactor {
  final FactorIcon icon;
  final String title;
  final String category;
  final String deltaLabel;   // "+35% risk"
  final double share;        // bar fill 0..1
  final bool protective;
  final List<RichPart> description;
  const ShapFactor({
    required this.icon,
    required this.title,
    required this.category,
    required this.deltaLabel,
    required this.share,
    required this.description,
    this.protective = false,
  });
}

class ExplainabilitySummary {
  final int index;
  final String riskLabel;
  final int confidence;
  final int amplifiersPct;
  final int bufferPct;
  final List<ShapFactor> factors;
  final String takeawayLead;
  final String takeawayKey;
  final String takeawayRest;
  final String takeawayBody;

  const ExplainabilitySummary({
    required this.index,
    required this.riskLabel,
    required this.confidence,
    required this.amplifiersPct,
    required this.bufferPct,
    required this.factors,
    required this.takeawayLead,
    required this.takeawayKey,
    required this.takeawayRest,
    required this.takeawayBody,
  });
}