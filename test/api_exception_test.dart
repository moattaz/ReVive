import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:revive/core/network/api_exception.dart';

DioException bad(int status, Map<String, dynamic> data) {
  final req = RequestOptions(path: '/x');
  return DioException(
    requestOptions: req,
    type: DioExceptionType.badResponse,
    response: Response(requestOptions: req, statusCode: status, data: data),
  );
}

void main() {
  test('401 invalid_credentials', () {
    final e = ApiException.from(bad(401, {'code': 'invalid_credentials'}));
    expect(e.type, ApiErrorType.unauthorized);
    expect(e.message, 'Wrong email or password.');
  });

  test('409 daily_assessment_limit', () {
    final e = ApiException.from(bad(409, {'code': 'daily_assessment_limit'}));
    expect(e.type, ApiErrorType.conflict);
    expect(e.code, 'daily_assessment_limit');
  });

  test('503 ml_unavailable is a server error with a friendly message', () {
    final e = ApiException.from(bad(503, {'code': 'ml_unavailable'}));
    expect(e.type, ApiErrorType.server);
    expect(e.message, contains('unavailable'));
  });

  test('400 validation maps field errors', () {
    final e = ApiException.from(bad(400, {
      'code': 'validation_error',
      'detail': 'One or more fields are invalid.',
      'errors': {'stress_level': ['Must be between 0 and 10.']},
    }));
    expect(e.type, ApiErrorType.validation);
    expect(e.fieldErrors['stress_level'], ['Must be between 0 and 10.']);
    expect(e.fullMessage, contains('stress_level'));
  });

  test('timeout and connection errors', () {
    final req = RequestOptions(path: '/x');
    expect(
      ApiException.from(DioException(requestOptions: req, type: DioExceptionType.receiveTimeout)).type,
      ApiErrorType.timeout,
    );
    expect(
      ApiException.from(DioException(requestOptions: req, type: DioExceptionType.connectionError)).type,
      ApiErrorType.network,
    );
  });
}