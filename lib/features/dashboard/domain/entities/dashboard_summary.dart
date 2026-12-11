import '../../../assessment/domain/entities/assessment_result.dart' show RiskLevel;

class LatestAssessment {
  final String id;
  final RiskLevel riskLevel;
  final DateTime createdAt;
  const LatestAssessment({required this.id, required this.riskLevel, required this.createdAt});

  factory LatestAssessment.fromJson(Map<String, dynamic> j) => LatestAssessment(
    id: j['id'] as String,
    riskLevel: RiskLevel.fromApi(j['risk_level'] as String),
    createdAt: DateTime.parse(j['created_at'] as String),
  );
}

class DashboardSummary {
  final String fullName;
  final LatestAssessment? latest; // null for a new student (not an error)
  final int unreadAlertsCount;
  final bool checkedInToday;
  final bool assessedToday;

  const DashboardSummary({
    required this.fullName,
    required this.latest,
    required this.unreadAlertsCount,
    required this.checkedInToday,
    required this.assessedToday,
  });

  String get firstName => fullName.trim().split(' ').first;

  factory DashboardSummary.fromJson(Map<String, dynamic> j) => DashboardSummary(
    fullName: j['full_name'] as String,
    latest: j['latest_assessment'] == null
        ? null
        : LatestAssessment.fromJson(j['latest_assessment'] as Map<String, dynamic>),
    unreadAlertsCount: j['unread_alerts_count'] as int,
    checkedInToday: j['checked_in_today'] as bool,
    assessedToday: j['assessed_today'] as bool,
  );
}