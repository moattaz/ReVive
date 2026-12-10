import '../entities/alerts_overview.dart';

abstract class AlertsRepository {
  Future<AlertsOverview> fetch();
  Future<AlertsOverview> recalibrate(AlertsOverview current);
}