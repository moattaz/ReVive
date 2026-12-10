import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/fake_dashboard_repository.dart';
import '../../domain/entities/dashboard_summary.dart';
import '../../domain/repositories/dashboard_repository.dart';

final dashboardRepositoryProvider =
Provider<DashboardRepository>((ref) => FakeDashboardRepository());

final dashboardProvider = FutureProvider<DashboardSummary>(
        (ref) => ref.watch(dashboardRepositoryProvider).fetchSummary());