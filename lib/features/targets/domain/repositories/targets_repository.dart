import '../entities/targets_summary.dart';

abstract class TargetsRepository {
  Future<TargetsSummary> fetch(int rangeIndex);
}