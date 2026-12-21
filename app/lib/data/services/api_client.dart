import 'package:app/utils/app_exception.dart';
import 'package:dio/dio.dart';

/// Thin wrapper over Dio: base URL, timeouts and error mapping.
final class ApiClient {
  ApiClient({required String baseUrl, Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: baseUrl,
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 15),
                listFormat: ListFormat.multi, // ?make=VW&make=BMW
              ),
            );

  final Dio _dio;

  /// GET [path] and return decoded JSON. Throws [AppException].
  Future<T> get<T>(String path, {Map<String, dynamic>? query}) async {
    try {
      final response = await _dio.get<T>(path, queryParameters: query);
      return response.data as T;
    } on DioException catch (e) {
      throw _map(e);
    }
  }

  /// POST [body] as JSON; the answer has no content. Throws [AppException].
  Future<void> post(String path, {required Map<String, dynamic> body}) async {
    try {
      await _dio.post<void>(path, data: body);
    } on DioException catch (e) {
      throw _map(e);
    }
  }

  AppException _map(DioException e) => switch (e.type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.receiveTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.connectionError =>
          const NetworkException(),
        DioExceptionType.badResponse => switch (e.response?.statusCode) {
            404 => const NotFoundException(),
            final code => ServerException(code ?? 0),
          },
        _ => const NetworkException(),
      };
}
