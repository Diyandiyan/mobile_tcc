import 'package:flutter/material.dart';
import '../../models/layanan_model.dart';
import '../order/create_order_page.dart';

class LayananDetailPage extends StatelessWidget {
  final LayananModel layanan;

  const LayananDetailPage({super.key, required this.layanan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(layanan.nama)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Kategori: ${layanan.kategori}',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            const Text(
              'Deskripsi:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(layanan.deskripsi ?? 'Tidak ada deskripsi detail.'),
            const SizedBox(height: 24),
            Text(
              'Mulai dari: Rp ${layanan.hargaMinimum.toInt()}',
              style: const TextStyle(
                fontSize: 18,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CreateOrderPage(layananId: layanan.id),
                    ),
                  );
                },
                child: const Text('PESAN SEKARANG'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
