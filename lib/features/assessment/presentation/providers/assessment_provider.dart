import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/fake_assessment_repository.dart';
import '../../domain/entities/assessment_input.dart';
import '../../domain/repositories/assessment_repository.dart';

final assessmentRepositoryProvider =
Provider<AssessmentRepository>((ref) => FakeAssessmentRepository());

class AssessmentNotifier extends Notifier<AssessmentInput> {
  @override
  AssessmentInput build() => const AssessmentInput();

  void setStudy(double v) => state = state.copyWith(studyHours: v);
  void setSleep(double v) => state = state.copyWith(sleepHours: v);
  void setTasks(int v) => state = state.copyWith(tasks: v.clamp(0, 30));
  void setStress(double v) => state = state.copyWith(stress: v);
  void setWorkload(double v) => state = state.copyWith(workload: v);
  void setSupport(int v) => state = state.copyWith(support: v);

  Future<void> submit() => ref.read(assessmentRepositoryProvider).submit(state);
}

final assessmentProvider =
NotifierProvider<AssessmentNotifier, AssessmentInput>(AssessmentNotifier.new);