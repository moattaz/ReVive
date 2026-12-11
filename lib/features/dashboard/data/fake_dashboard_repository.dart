import '../../assessment/domain/entities/assessment_result.dart' show RiskLevel;
import '../domain/entities/dashboard_summary.dart';
import '../domain/repositories/dashboard_repository.dart';

class FakeDashboardRepository implements DashboardRepository {
  @override
  Future<DashboardSummary> fetch() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return DashboardSummary(
      fullName: 'Sara Ahmed',
      latest: LatestAssessment(
        id: 'fake-assessment',
        riskLevel: RiskLevel.medium,
        createdAt: DateTime.now().toUtc().subtract(const Duration(hours: 5)),
      ),
      unreadAlertsCount: 1,
      checkedInToday: false,
      assessedToday: false,
    );
  }
}