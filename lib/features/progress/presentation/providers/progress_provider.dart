import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/fake_progress_repository.dart';
import '../../domain/entities/progress_summary.dart';
import '../../domain/repositories/progress_repository.dart';

final progressRepositoryProvider =
Provider<ProgressRepository>((ref) => FakeProgressRepository());

class ProgressRangeNotifier extends Notifier<int> {
  @override
  int build() => 0; // 7 Days, 14 Days, 30 Days, Semester
  void set(int i) => state = i;
}

final progressRangeProvider =
NotifierProvider<ProgressRangeNotifier, int>(ProgressRangeNotifier.new);

final progressProvider = FutureProvider<ProgressSummary>((ref) {
  final range = ref.watch(progressRangeProvider);
  return ref.watch(progressRepositoryProvider).fetch(range);
});