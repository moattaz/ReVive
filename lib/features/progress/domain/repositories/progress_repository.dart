import '../../../check_in/domain/entities/check_in_entry.dart';
import '../entities/history.dart';

abstract class ProgressRepository {
  /// GET /api/assessments?page=&page_size= (max 50)
  Future<Paged<AssessmentDetail>> assessments({int page = 1, int pageSize = 20});

  /// GET /api/logs?page=&page_size= (max 100)
  Future<Paged<DailyLog>> logs({int page = 1, int pageSize = 30});
}