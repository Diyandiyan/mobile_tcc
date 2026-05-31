import 'package:flutter/material.dart';
import '../../models/order_model.dart';
import 'tracking_page.dart';
import 'rating_page.dart'; // Pastikan file ini sudah ada

class OrderDetailPage extends StatelessWidget {
  final OrderModel order;

  const OrderDetailPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail ${order.orderCode}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Status: ${order.status.toUpperCase()}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 16),
            const Text('Alamat Servis:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text(order.alamatServis),
            const SizedBox(height: 16),
            const Text('Keluhan/Kerusakan:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text(order.deskripsiKerusakan),
            const SizedBox(height: 16),
            Text(
              'Jadwal: ${order.jadwalTanggal}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            const Spacer(),

            // Logika Tombol Aksi
            // 1. Tombol Lacak (Muncul jika sedang dalam perjalanan/proses)
            if (order.status == 'on_the_way' || order.status == 'in_progress')
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TrackingPage(
                            orderId: order.id.toString(),
                            teknisiId: '1',
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange),
                    child: const Text('LACAK TEKNISI'),
                  ),
                ),
              ),

            // 2. Tombol Rating (Muncul jika sudah selesai/complete)
            if (order.status == 'complete')
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RatingPage(orderId: order.id),
                      ),
                    );
                  },
                  child: const Text('BERI RATING & BAYAR',
                      style: TextStyle(color: Colors.white)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
