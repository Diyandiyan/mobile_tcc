import 'package:dio/dio.dart';
import '../core/network/dio_client.dart';

class TeknisiService {
  // Mengambil daftar tugas dari endpoint antrean
  Future<List<dynamic>> fetchTugas() async {
    try {
      final response = await DioClient.dio.get('/order/antrean');
      if (response.statusCode == 200) {
        return response.data['data'] ?? [];
      }
      return [];
    } catch (e) {
      print("Error fetching tugas: $e");
      return [];
    }
  }

  // Fungsi untuk mengambil tugas (update status ke 'on_the_way')
  Future<bool> ambilTugas(int orderId) async {
    try {
      final response = await DioClient.dio
          .put('/order/$orderId/status', data: {'status': 'on_the_way'});
      return response.statusCode == 200;
    } catch (e) {
      print("Error mengambil tugas: $e");
      return false;
    }
  }

  // TAMBAHAN: Fungsi untuk update status (diperlukan oleh tugas_detail_page.dart)
  Future<bool> updateStatus(int orderId, String status) async {
    try {
      final response = await DioClient.dio
          .put('/order/$orderId/status', data: {'status': status});
      return response.statusCode == 200;
    } catch (e) {
      print("Error update status: $e");
      return false;
    }
  }
}
