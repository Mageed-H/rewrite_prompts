import 'package:dio/dio.dart';

/// Thin wrapper over [Dio] for typed JSON POST responses (DRY).
class ApiClient {
  ApiClient({required Dio dio}) : _dio = dio;

  final Dio _dio;

  Future<Map<String, dynamic>> postJson(
    String path, {
    Map<String, dynamic>? data,
  }) async {
    final response = await _dio.post<dynamic>(path, data: data);
    final raw = response.data;
    if (raw is Map<String, dynamic>) {
      return raw;
    }
    if (raw is Map) {
      return raw.cast<String, dynamic>();
    }
    throw DioException(
      requestOptions: response.requestOptions,
      message: 'Expected JSON object in response body',
      type: DioExceptionType.badResponse,
    );
  }
}
