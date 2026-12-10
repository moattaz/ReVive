class CheckInEntry {
  final double sleepHours;
  final double studyHours;
  final double deepFocusHours;
  final double prepHours;
  final int tasks;
  final int energy; // 0 Drained .. 4 Rested

  const CheckInEntry({
    this.sleepHours = 6.5,
    this.studyHours = 7.0,
    this.deepFocusHours = 4.5,
    this.prepHours = 2.5,
    this.tasks = 6,
    this.energy = 2,
  });

  CheckInEntry copyWith({double? sleepHours, double? studyHours, int? tasks, int? energy}) =>
      CheckInEntry(
        sleepHours: sleepHours ?? this.sleepHours,
        studyHours: studyHours ?? this.studyHours,
        deepFocusHours: deepFocusHours,
        prepHours: prepHours,
        tasks: tasks ?? this.tasks,
        energy: energy ?? this.energy,
      );
}