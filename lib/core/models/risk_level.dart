enum RiskLevel {
  low,
  medium,
  high;

  static RiskLevel fromApi(String s) => switch (s) {
    'Low' => RiskLevel.low,
    'Medium' => RiskLevel.medium,
    'High' => RiskLevel.high,
    _ => throw FormatException('Unknown risk level: $s'),
  };

  String get label => switch (this) {
    RiskLevel.low => 'Low',
    RiskLevel.medium => 'Medium',
    RiskLevel.high => 'High',
  };
}