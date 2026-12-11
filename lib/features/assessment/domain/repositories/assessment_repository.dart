import '../entities/assessment_input.dart';
import '../entities/assessment_result.dart';

abstract class AssessmentRepository {
  /// POST /api/assessments  (201). Throws ApiException: 400, 409 daily_assessment_limit, 502, 503.
  Future<AssessmentResult> submit(AssessmentInput input);

  /// GET /api/assessments/latest. Returns null when the student has no assessment (404 no_assessment).
  Future<AssessmentResult?> latest();
}