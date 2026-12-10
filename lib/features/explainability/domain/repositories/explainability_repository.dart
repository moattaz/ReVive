import '../entities/explainability_summary.dart';

abstract class ExplainabilityRepository {
  Future<ExplainabilitySummary> fetch();
}