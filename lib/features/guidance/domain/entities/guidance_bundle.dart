import '../../../assessment/domain/entities/assessment_result.dart';

class GuidanceBundle {
  final RiskLevel riskLevel;
  final List<GuidanceItem> items;
  const GuidanceBundle({required this.riskLevel, required this.items});

  factory GuidanceBundle.fromJson(Map<String, dynamic> j) => GuidanceBundle(
    riskLevel: RiskLevel.fromApi(j['risk_level'] as String),
    items: (j['items'] as List)
        .map((e) => GuidanceItem.fromJson(e as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => a.displayOrder.compareTo(b.displayOrder)),
  );
}