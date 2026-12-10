import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/fake_intervention_repository.dart';
import '../../domain/entities/guideline.dart';
import '../../domain/repositories/intervention_repository.dart';

final interventionRepositoryProvider =
Provider<InterventionRepository>((ref) => FakeInterventionRepository());

class PlanState {
  final List<Guideline> items;
  final GuidelineFilter filter;
  const PlanState({required this.items, this.filter = GuidelineFilter.all});

  PlanState copyWith({List<Guideline>? items, GuidelineFilter? filter}) =>
      PlanState(items: items ?? this.items, filter: filter ?? this.filter);

  bool _match(Guideline g, GuidelineFilter f) => switch (f) {
    GuidelineFilter.all => true,
    GuidelineFilter.sleep => g.category == GuidelineCategory.sleep,
    GuidelineFilter.pacing => g.category == GuidelineCategory.pacing,
    GuidelineFilter.rest => g.category == GuidelineCategory.rest,
  };

  int count(GuidelineFilter f) => items.where((g) => _match(g, f)).length;
  List<Guideline> get visible => items.where((g) => _match(g, filter)).toList();
  int get completed => items.where((g) => g.completed).length;
  int get percent => items.isEmpty ? 0 : (completed * 100 / items.length).round();
}

class PlanNotifier extends AsyncNotifier<PlanState> {
  @override
  Future<PlanState> build() async =>
      PlanState(items: await ref.read(interventionRepositoryProvider).fetchGuidelines());

  void setFilter(GuidelineFilter f) => state = state.whenData((s) => s.copyWith(filter: f));

  void toggle(String id) => state = state.whenData((s) => s.copyWith(
    items: [
      for (final g in s.items)
        if (g.id == id)
          g.copyWith(completed: !g.completed, completedAt: 'Completed just now')
        else
          g,
    ],
  ));
}

final planProvider = AsyncNotifierProvider<PlanNotifier, PlanState>(PlanNotifier.new);