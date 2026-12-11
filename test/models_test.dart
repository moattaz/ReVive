import 'package:flutter_test/flutter_test.dart';
import 'package:revive/features/alerts/domain/entities/alerts_overview.dart';
import 'package:revive/features/assessment/domain/entities/assessment_input.dart';
import 'package:revive/features/assessment/domain/entities/assessment_result.dart';
import 'package:revive/features/check_in/domain/entities/check_in_entry.dart';
import 'package:revive/features/dashboard/domain/entities/dashboard_summary.dart';

void main() {
  group('AssessmentInput', () {
    test('sends exactly the 10 model features', () {
      final json = const AssessmentInput(depressionScore: 2.1, physicalActivity: 3).toJson();
      expect(json.keys.toSet(), {
        'stress_level', 'anxiety_score', 'depression_score', 'exam_pressure',
        'study_hours_per_day', 'sleep_hours', 'social_support',
        'financial_stress', 'family_expectation', 'physical_activity',
      });
      expect(json.containsKey('date'), isFalse);
    });

    test('incomplete input cannot be serialized', () {
      expect(() => const AssessmentInput().toJson(), throwsStateError);
    });
  });

  group('AssessmentResult', () {
    Map<String, dynamic> body({String level = 'Medium', Object? version = '1.0.0'}) => {
      'id': 'x',
      'risk_level': level,
      'model_version': version,
      'local_date': '2026-12-09',
      'created_at': '2026-12-09T16:40:00Z',
      'guidance': [
        {'id': 2, 'category': 'study', 'title': 'b', 'content': 'c', 'display_order': 2},
        {'id': 1, 'category': 'sleep', 'title': 'a', 'content': 'c', 'display_order': 1},
      ],
    };

    test('parses and sorts guidance by display_order', () {
      final r = AssessmentResult.fromJson(body());
      expect(r.riskLevel, RiskLevel.medium);
      expect(r.guidance.map((g) => g.id), [1, 2]);
    });

    test('model_version may be null', () {
      expect(AssessmentResult.fromJson(body(version: null)).modelVersion, isNull);
    });

    test('unknown risk level is rejected', () {
      expect(() => AssessmentResult.fromJson(body(level: 'Severe')), throwsFormatException);
    });
  });

  group('DashboardSummary', () {
    test('latest_assessment can be null (new student)', () {
      final d = DashboardSummary.fromJson({
        'full_name': 'Sara Ahmed',
        'latest_assessment': null,
        'unread_alerts_count': 0,
        'checked_in_today': false,
        'assessed_today': false,
      });
      expect(d.latest, isNull);
      expect(d.firstName, 'Sara');
    });
  });

  group('CheckInEntry', () {
    test('never sends a date, omits blank notes', () {
      final json = const CheckInEntry(notes: '   ').toJson();
      expect(json.containsKey('local_date'), isFalse);
      expect(json.containsKey('notes'), isFalse);
      expect(json['mood'], 3);
    });

    test('DailyLog parses ints sent as numbers', () {
      final l = DailyLog.fromJson({
        'id': 'l', 'local_date': '2026-12-09', 'mood': 4,
        'sleep_hours': 6, 'study_hours': 4.5, 'stress_level': 7,
        'tasks_count': 5, 'notes': null,
        'created_at': '2026-12-09T10:00:00Z', 'submitted_at': '2026-12-09T10:00:00Z',
      });
      expect(l.entry.sleepHours, 6.0);
      expect(l.entry.notes, '');
    });
  });

  group('AlertsOverview', () {
    AlertItem a(String id, {bool read = false}) => AlertItem(
      id: id,
      type: AlertType.dailyLog,
      message: 'm',
      isRead: read,
      readAt: read ? DateTime.utc(2026, 12, 9) : null,
      createdAt: DateTime.utc(2026, 12, 9),
    );

    test('unread count and marking as read', () {
      final o = AlertsOverview([a('1'), a('2'), a('3', read: true)]);
      expect(o.unreadCount, 2);
      expect(o.withRead({'1'}).unreadCount, 1);
    });

    test('unknown alert type is rejected', () {
      expect(() => AlertType.fromApi('weekly'), throwsFormatException);
    });
  });
}