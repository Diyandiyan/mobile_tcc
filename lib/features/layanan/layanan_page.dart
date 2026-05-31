import 'package:flutter/material.dart';
import 'package:marketplace_mobile/features/layanan/layanan_detail_page.dart';
import 'package:marketplace_mobile/models/layanan_model.dart';
import '../../core/network/dio_client.dart';

class LayananPage extends StatefulWidget {
  const LayananPage({super.key});

  @override
  State<LayananPage> createState() => _LayananPageState();
}

class _LayananPageState extends State<LayananPage> {
  // Fungsi untuk ambil data dari endpoint '/' yang kamu buat tadi
  Future<List<dynamic>> _fetchLayanan() async {
    try {
      // Pastikan endpoint di ApiEndpoints.layanan adalah '/layanan' atau sesuai configmu
      final response = await DioClient.dio.get('/layanan'); 
      return response.data['data']; 
    } catch (e) {
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pilih Layanan")),
      body: FutureBuilder<List<dynamic>>(
        future: _fetchLayanan(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Tidak ada layanan tersedia"));
          }

          final services = snapshot.data!;
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 0.85,
            ),
            itemCount: services.length,
            // Di dalam LayananPage, pada itemBuilder:
            itemBuilder: (context, index) {
              final item = services[index];
              
              // BUNGKUS DENGAN InkWell agar bisa diklik
              return InkWell(
                onTap: () {
                  // 1. Ubah data JSON dari API menjadi LayananModel
                  final layananObj = LayananModel.fromJson(item); 
                  
                  // 2. Navigasi ke Detail
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LayananDetailPage(layanan: layananObj),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white, 
                    borderRadius: BorderRadius.circular(20), 
                    boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10)]
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.build, size: 40, color: Color(0xFF1E88E5)),
                      const SizedBox(height: 12),
                      Text(item['nama'] ?? 'Tanpa Nama', style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text("Min: Rp ${item['harga_minimum']}", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}