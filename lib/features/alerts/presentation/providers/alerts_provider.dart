import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/fake_alerts_repository.dart';
import '../../domain/entities/alerts_overview.dart';
import '../../domain/repositories/alerts_repository.dart';

final alertsRepositoryProvider = Provider<AlertsRepository>((ref) => FakeAlertsRepository());

class AlertsState {
  final AlertsOverview overview;
  final bool recalibrating;
  const AlertsState(this.overview, {this.recalibrating = false});
  AlertsState copyWith({AlertsOverview? overview, bool? recalibrating}) =>
      AlertsState(overview ?? this.overview, recalibrating: recalibrating ?? this.recalibrating);
}

class AlertsNotifier extends AsyncNotifier<AlertsState> {
  @override
  Future<AlertsState> build() async =>
      AlertsState(await ref.read(alertsRepositoryProvider).fetch());

  void dismiss(String id) => state = state.whenData(
        (s) => s.copyWith(
      overview: s.overview.copyWith(items: s.overview.items.where((i) => i.id != id).toList()),
    ),
  );

  Future<void> recalibrate() async {
    final s = state.value;
    if (s == null || s.recalibrating) return;
    state = AsyncData(s.copyWith(recalibrating: true));
    final fresh = await ref.read(alertsRepositoryProvider).recalibrate(s.overview);
    state = AsyncData(AlertsState(fresh));
  }
}

final alertsProvider = AsyncNotifierProvider<AlertsNotifier, AlertsState>(AlertsNotifier.new);