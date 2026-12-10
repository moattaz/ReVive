import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/fake_check_in_repository.dart';
import '../../domain/entities/check_in_entry.dart';
import '../../domain/repositories/check_in_repository.dart';

final checkInRepositoryProvider =
Provider<CheckInRepository>((ref) => FakeCheckInRepository());

class CheckInNotifier extends Notifier<CheckInEntry> {
  @override
  CheckInEntry build() => const CheckInEntry();

  void setSleep(double v) => state = state.copyWith(sleepHours: v.clamp(0, 14).toDouble());
  void setStudy(double v) => state = state.copyWith(studyHours: v.clamp(0, 18).toDouble());
  void setTasks(int v) => state = state.copyWith(tasks: v.clamp(0, 30));
  void setEnergy(int v) => state = state.copyWith(energy: v);

  Future<void> save() => ref.read(checkInRepositoryProvider).save(state);
}

final checkInProvider = NotifierProvider<CheckInNotifier, CheckInEntry>(CheckInNotifier.new);