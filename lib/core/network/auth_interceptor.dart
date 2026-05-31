import 'package:dio/dio.dart';
import '../storage/secure_storage.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await SecureStorage.getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      // Token tidak valid atau kedaluwarsa
      await SecureStorage.deleteToken();
      print("Sesi habis. Harus login ulang.");
      // TODO: Implementasi navigasi paksa ke halaman login (bisa via GetX/GoRouter)
    }
    return handler.next(err);
  }
}
