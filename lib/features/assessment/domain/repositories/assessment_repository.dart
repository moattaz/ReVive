import '../entities/assessment_input.dart';

abstract class AssessmentRepository {
  Future<void> submit(AssessmentInput input);
}