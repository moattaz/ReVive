enum RingKind { sleep, study, task }

class MetricRing {
  final RingKind kind;
  final String label;
  final String detail;
  final String percentLabel;
  final double progress; // 0..1
  final bool isAlert;
  const MetricRing({
    required this.kind,
    required this.label,
    required this.detail,
    required this.percentLabel,
    required this.progress,
    this.isAlert = false,
  });
}

class Intervention {
  final String tag;
  final String title;
  final String body;
  final String footerLabel;
  final String actionLabel;
  final bool highlighted;
  const Intervention({
    required this.tag,
    required this.title,
    required this.body,
    required this.footerLabel,
    required this.actionLabel,
    this.highlighted = false,
  });
}

class DashboardSummary {
  final String dateLabel;
  final String userName;
  final String stageLabel;
  final int riskScore;
  final String levelLabel;
  final String explanation;
  final String latencyLabel;
  final String latencyValue;
  final List<MetricRing> rings;
  final List<Intervention> interventions;
  final String sanctuaryTag;
  final String sanctuaryTitle;
  final String sanctuaryBody;

  const DashboardSummary({
    required this.dateLabel,
    required this.userName,
    required this.stageLabel,
    required this.riskScore,
    required this.levelLabel,
    required this.explanation,
    required this.latencyLabel,
    required this.latencyValue,
    required this.rings,
    required this.interventions,
    required this.sanctuaryTag,
    required this.sanctuaryTitle,
    required this.sanctuaryBody,
  });
}