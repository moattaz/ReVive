enum AlertSeverity { critical, moderate, positive }
enum SpanStyle { plain, bold, danger }
enum ActionKind { filled, neutral, tonal }

class AlertSpan {
  final String text;
  final SpanStyle style;
  const AlertSpan(this.text, [this.style = SpanStyle.plain]);
}

class AlertAction {
  final String label;
  final ActionKind kind;
  final bool dismiss;
  const AlertAction(this.label, this.kind, {this.dismiss = false});
}

class AlertStrip {
  final String label;
  final String value;
  final bool danger;
  const AlertStrip(this.label, this.value, {this.danger = false});
}

class AlertItem {
  final String id;
  final AlertSeverity severity;
  final String tag;
  final String time;
  final String title;
  final List<AlertSpan> body;
  final AlertStrip? strip;
  final List<AlertAction> actions;
  const AlertItem({
    required this.id,
    required this.severity,
    required this.tag,
    required this.time,
    required this.title,
    required this.body,
    this.strip,
    this.actions = const [],
  });
}

class AlertsOverview {
  final String updatedLabel;
  final int driftRatios;
  final List<AlertItem> items;
  const AlertsOverview({
    required this.updatedLabel,
    required this.driftRatios,
    required this.items,
  });

  AlertsOverview copyWith({String? updatedLabel, int? driftRatios, List<AlertItem>? items}) =>
      AlertsOverview(
        updatedLabel: updatedLabel ?? this.updatedLabel,
        driftRatios: driftRatios ?? this.driftRatios,
        items: items ?? this.items,
      );
}