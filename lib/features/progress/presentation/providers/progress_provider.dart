import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/network/dio_client.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../check_in/domain/entities/check_in_entry.dart';
import '../../data/fake_progress_repository.dart';
import '../../data/remote_progress_repository.dart';
import '../../domain/entities/history.dart';
import '../../domain/repositories/progress_repository.dart';

final progressRepositoryProvider = Provider<ProgressRepository>((ref) =>
AppConfig.useFake ? FakeProgressRepository() : RemoteProgressRepository(ref.watch(dioProvider)));

class PagedState<T> {
  final List<T> items;
  final int page;
  final int totalCount;
  final bool loadingMore;
  const PagedState({
    required this.items,
    required this.page,
    required this.totalCount,
    this.loadingMore = false,
  });

  bool get hasMore => items.length < totalCount;

  PagedState<T> copyWith({bool? loadingMore}) => PagedState(
    items: items,
    page: page,
    totalCount: totalCount,
    loadingMore: loadingMore ?? this.loadingMore,
  );
}

abstract class _PagedNotifier<T> extends AsyncNotifier<PagedState<T>> {
  Future<Paged<T>> fetchPage(int page);

  @override
  Future<PagedState<T>> build() async {
    ref.watch(authProvider); // reset when the account changes
    final p = await fetchPage(1);
    return PagedState(items: p.items, page: 1, totalCount: p.totalCount);
  }

  Future<void> loadMore() async {
    final cur = state.value;
    if (cur == null || cur.loadingMore || !cur.hasMore) return;
    state = AsyncData(cur.copyWith(loadingMore: true));
    try {
      final p = await fetchPage(cur.page + 1);
      state = AsyncData(PagedState(
        items: [...cur.items, ...p.items],
        page: cur.page + 1,
        totalCount: p.totalCount,
      ));
    } catch (_) {
      state = AsyncData(cur.copyWith(loadingMore: false));
    }
  }
}

class AssessmentHistoryNotifier extends _PagedNotifier<AssessmentDetail> {
  @override
  Future<Paged<AssessmentDetail>> fetchPage(int page) =>
      ref.read(progressRepositoryProvider).assessments(page: page);
}

class LogHistoryNotifier extends _PagedNotifier<DailyLog> {
  @override
  Future<Paged<DailyLog>> fetchPage(int page) =>
      ref.read(progressRepositoryProvider).logs(page: page);
}

final assessmentHistoryProvider =
AsyncNotifierProvider<AssessmentHistoryNotifier, PagedState<AssessmentDetail>>(
    AssessmentHistoryNotifier.new);

final logHistoryProvider =
AsyncNotifierProvider<LogHistoryNotifier, PagedState<DailyLog>>(LogHistoryNotifier.new);