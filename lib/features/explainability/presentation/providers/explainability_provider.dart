import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/fake_explainability_repository.dart';
import '../../domain/entities/explainability_summary.dart';
import '../../domain/repositories/explainability_repository.dart';

final explainabilityRepositoryProvider =
Provider<ExplainabilityRepository>((ref) => FakeExplainabilityRepository());

final explainabilityProvider = FutureProvider<ExplainabilitySummary>(
        (ref) => ref.watch(explainabilityRepositoryProvider).fetch());