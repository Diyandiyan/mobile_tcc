import 'package:dio/dio.dart';
import 'api_endpoints.dart';
import 'auth_interceptor.dart';

class DioClient {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  static Dio get dio {
    // Hindari penambahan interceptor ganda
    if (_dio.interceptors.isEmpty) {
      _dio.interceptors.add(AuthInterceptor());
    }
    return _dio;
  }
}