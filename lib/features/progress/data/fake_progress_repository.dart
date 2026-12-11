import '../../check_in/domain/entities/check_in_entry.dart';
import '../../../core/models/risk_level.dart';
import '../domain/entities/history.dart';
import '../domain/repositories/progress_repository.dart';

class FakeProgressRepository implements ProgressRepository {
  static String _date(int daysAgo) =>
      DateTime.now().toUtc().subtract(Duration(days: daysAgo)).toIso8601String().substring(0, 10);

  late final List<AssessmentDetail> _assessments = List.generate(8, (i) {
    const levels = [
      RiskLevel.medium, RiskLevel.medium, RiskLevel.high, RiskLevel.high,
      RiskLevel.medium, RiskLevel.medium, RiskLevel.low, RiskLevel.low,
    ];
    return AssessmentDetail(
      id: 'a$i',
      riskLevel: levels[i],
      modelVersion: '1.0.0',
      localDate: _date(i * 3),
      createdAt: DateTime.now().toUtc().subtract(Duration(days: i * 3)),
      features: {
        for (final k in AssessmentDetail.featureKeys) k: (3 + (i + k.length) % 6).toDouble(),
      },
    );
  });

  late final List<DailyLog> _logs = List.generate(14, (i) {
    final now = DateTime.now().toUtc().subtract(Duration(days: i));
    return DailyLog(
      id: 'l$i',
      localDate: _date(i),
      entry: CheckInEntry(
        mood: 1 + (i % 5),
        sleepHours: 5 + (i % 4) * 0.5,
        studyHours: 3 + (i % 5),
        stressLevel: (3 + (i * 7) % 6).toDouble(),
        tasksCount: 2 + i % 5,
        notes: i % 4 == 0 ? 'Busy day' : '',
      ),
      createdAt: now,
      submittedAt: now,
    );
  });

  Paged<T> _slice<T>(List<T> all, int page, int size) {
    final start = (page - 1) * size;
    final items = start >= all.length ? <T>[] : all.sublist(start, (start + size).clamp(0, all.length));
    return Paged(page: page, pageSize: size, totalCount: all.length, items: items);
  }

  @override
  Future<Paged<AssessmentDetail>> assessments({int page = 1, int pageSize = 20}) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _slice(_assessments, page, pageSize);
  }

  @override
  Future<Paged<DailyLog>> logs({int page = 1, int pageSize = 30}) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _slice(_logs, page, pageSize);
  }
}