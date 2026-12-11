import 'package:dio/dio.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../domain/entities/assessment_input.dart';
import '../domain/entities/assessment_result.dart';
import '../domain/repositories/assessment_repository.dart';

class RemoteAssessmentRepository implements AssessmentRepository {
  final Dio _dio;
  RemoteAssessmentRepository(this._dio);

  AssessmentResult _parse(dynamic data) {
    try {
      return AssessmentResult.fromJson(data as Map<String, dynamic>);
    } on FormatException {
      throw const ApiException('Unexpected response from the server.');
    } on TypeError {
      throw const ApiException('Unexpected response from the server.');
    }
  }

  @override
  Future<AssessmentResult> submit(AssessmentInput input) => guard(() async {
    final r = await _dio.post('/api/assessments', data: input.toJson());
    return _parse(r.data);
  });

  @override
  Future<AssessmentResult?> latest() => guard(() async {
    try {
      final r = await _dio.get('/api/assessments/latest');
      return _parse(r.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null; // no_assessment
      rethrow;
    }
  });
}