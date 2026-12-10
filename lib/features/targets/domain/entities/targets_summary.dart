class StudySleepMetric {
  final String value, status, optimal, low, mid, high, alert, rationale;
  final double zoneStart, zoneEnd, fill, marker;
  const StudySleepMetric({
    required this.value,
    required this.status,
    required this.optimal,
    required this.low,
    required this.mid,
    required this.high,
    required this.alert,
    required this.rationale,
    required this.zoneStart,
    required this.zoneEnd,
    required this.fill,
    required this.marker,
  });
}

class TaskDensityMetric {
  final String value, status, optimal, currentLabel, targetLabel, alert, rationale;
  final double currentFill, targetFill;
  const TaskDensityMetric({
    required this.value,
    required this.status,
    required this.optimal,
    required this.currentLabel,
    required this.targetLabel,
    required this.alert,
    required this.rationale,
    required this.currentFill,
    required this.targetFill,
  });
}

class RecoveryMetric {
  final String value, status, optimal, ringNumber, headline, description, actionLabel;
  final double ringProgress;
  const RecoveryMetric({
    required this.value,
    required this.status,
    required this.optimal,
    required this.ringNumber,
    required this.headline,
    required this.description,
    required this.actionLabel,
    required this.ringProgress,
  });
}

class SleepRegularityMetric {
  final String value, status, optimal, variance, footerLeft, footerRight;
  final List<double> points; // 0..1
  const SleepRegularityMetric({
    required this.value,
    required this.status,
    required this.optimal,
    required this.variance,
    required this.footerLeft,
    required this.footerRight,
    required this.points,
  });
}

class TargetsSummary {
  final int offTarget;
  final String pValue, bannerTitle, bannerBody, peerBody;
  final StudySleepMetric studySleep;
  final TaskDensityMetric taskDensity;
  final RecoveryMetric recovery;
  final SleepRegularityMetric sleepRegularity;
  const TargetsSummary({
    required this.offTarget,
    required this.pValue,
    required this.bannerTitle,
    required this.bannerBody,
    required this.peerBody,
    required this.studySleep,
    required this.taskDensity,
    required this.recovery,
    required this.sleepRegularity,
  });
}