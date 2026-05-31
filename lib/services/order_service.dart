// lib/services/order_service.dart

import 'package:dio/dio.dart';
import '../core/network/dio_client.dart';
import '../core/network/api_endpoints.dart';
import '../models/order_model.dart';

class OrderService {
  // Tambahkan fungsi ini agar error hilang
  Future<bool> createOrder(Map<String, dynamic> orderData) async {
    try {
      final response = await DioClient.dio.post(
        ApiEndpoints.createOrder, // Pastikan endpoint ini sudah di-set
        data: orderData,
      );

      return response.statusCode == 201 || response.statusCode == 200;
    } catch (e) {
      print("Error creating order: $e");
      return false;
    }
  }

  // Tambahkan fungsi ini agar error hilang
  Future<List<OrderModel>> getMyOrders() async {
    try {
      final response = await DioClient.dio.get(ApiEndpoints.orders);
      print("HASIL DARI BACKEND: ${response.data}");
      if (response.statusCode == 200) {
        List<dynamic> data = response.data['data'];
        return data.map((json) => OrderModel.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print("Error fetching orders: $e");
      return [];
    }
  }
}
