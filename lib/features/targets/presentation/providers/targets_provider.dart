import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/fake_targets_repository.dart';
import '../../domain/entities/targets_summary.dart';
import '../../domain/repositories/targets_repository.dart';

final targetsRepositoryProvider =
Provider<TargetsRepository>((ref) => FakeTargetsRepository());

class TimeRangeNotifier extends Notifier<int> {
  @override
  int build() => 1; // 0 Day, 1 7-Day Avg, 2 30-Day Trend
  void set(int i) => state = i;
}

final timeRangeProvider = NotifierProvider<TimeRangeNotifier, int>(TimeRangeNotifier.new);

final targetsProvider = FutureProvider<TargetsSummary>((ref) {
  final range = ref.watch(timeRangeProvider);
  return ref.watch(targetsRepositoryProvider).fetch(range);
});