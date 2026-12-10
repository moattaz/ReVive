class AssessmentInput {
  final double studyHours;  // 0..14
  final double sleepHours;  // 3..11
  final int tasks;
  final double stress;      // 0..1
  final double workload;    // 0..1
  final int support;        // 1..5

  const AssessmentInput({
    this.studyHours = 6.5,
    this.sleepHours = 7.0,
    this.tasks = 5,
    this.stress = 0.4,
    this.workload = 0.4,
    this.support = 4,
  });

  AssessmentInput copyWith({
    double? studyHours,
    double? sleepHours,
    int? tasks,
    double? stress,
    double? workload,
    int? support,
  }) =>
      AssessmentInput(
        studyHours: studyHours ?? this.studyHours,
        sleepHours: sleepHours ?? this.sleepHours,
        tasks: tasks ?? this.tasks,
        stress: stress ?? this.stress,
        workload: workload ?? this.workload,
        support: support ?? this.support,
      );
}