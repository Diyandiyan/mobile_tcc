import 'package:dio/dio.dart';
import '../core/network/dio_client.dart';
import '../core/network/api_endpoints.dart';
import '../core/storage/secure_storage.dart';

class AuthService {
  // Mengembalikan Map berisi 'error' dan 'role'
  Future<Map<String, String?>> login(String email, String password) async {
    try {
      final response = await DioClient.dio.post(
        ApiEndpoints.login,
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        final token = response.data['token'];
        final role = response.data['user']['role'].toString(); // Ambil role dari response
        await SecureStorage.saveToken(token);
        
        return {'error': null, 'role': role}; // Sukses, bawa role-nya
      }
      return {'error': response.data['message'] ?? 'Login gagal', 'role': null};
    } on DioException catch (e) {
      return {
        'error': e.response?.data['message'] ?? 'Terjadi kesalahan server',
        'role': null
      };
    }
  }

  Future<String?> register(
      String name, String email, String phone, String password) async {
    try {
      final response = await DioClient.dio.post(
        ApiEndpoints.register,
        data: {
          'name': name,
          'email': email,
          'phone': phone,
          'password': password,
          'role': 'customer' // Default role
        },
      );

      if (response.statusCode == 201 && response.data['success'] == true) {
        return null; // Null berarti sukses
      }
      return response.data['message'] ?? 'Gagal mendaftar';
    } on DioException catch (e) {
      return e.response?.data['message'] ??
          e.response?.data['error'] ??
          'Terjadi kesalahan server';
    }
  }
}
