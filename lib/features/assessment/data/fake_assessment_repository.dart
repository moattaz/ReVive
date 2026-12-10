import '../domain/entities/assessment_input.dart';
import '../domain/repositories/assessment_repository.dart';

class FakeAssessmentRepository implements AssessmentRepository {
  @override
  Future<void> submit(AssessmentInput input) async {
    await Future.delayed(const Duration(milliseconds: 600));
  }
}