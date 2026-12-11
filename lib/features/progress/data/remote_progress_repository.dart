import 'package:dio/dio.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../../check_in/domain/entities/check_in_entry.dart';
import '../domain/entities/history.dart';
import '../domain/repositories/progress_repository.dart';

class RemoteProgressRepository implements ProgressRepository {
  final Dio _dio;
  RemoteProgressRepository(this._dio);

  T _parse<T>(T Function() f) {
    try {
      return f();
    } on FormatException {
      throw const ApiException('Unexpected response from the server.');
    } on TypeError {
      throw const ApiException('Unexpected response from the server.');
    }
  }

  @override
  Future<Paged<AssessmentDetail>> assessments({int page = 1, int pageSize = 20}) => guard(() async {
    final r = await _dio.get('/api/assessments', queryParameters: {'page': page, 'page_size': pageSize});
    return _parse(() => Paged.fromJson(r.data as Map<String, dynamic>, AssessmentDetail.fromJson));
  });

  @override
  Future<Paged<DailyLog>> logs({int page = 1, int pageSize = 30}) => guard(() async {
    final r = await _dio.get('/api/logs', queryParameters: {'page': page, 'page_size': pageSize});
    return _parse(() => Paged.fromJson(r.data as Map<String, dynamic>, DailyLog.fromJson));
  });
}