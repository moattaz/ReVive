import '../entities/progress_summary.dart';

abstract class ProgressRepository {
  Future<ProgressSummary> fetch(int rangeIndex);
}