import 'package:flutter/material.dart';
import '../../core/network/dio_client.dart';

class RatingPage extends StatefulWidget {
  final int orderId;
  const RatingPage({super.key, required this.orderId});

  @override
  State<RatingPage> createState() => _RatingPageState();
}

class _RatingPageState extends State<RatingPage> {
  double _rating = 5.0;
  final _ulasanController = TextEditingController();

  Future<void> _submitRating() async {
    print("DEBUG: OrderID yang dikirim = ${widget.orderId}");
    try {
      // Path disesuaikan dengan app.js (tanpa prefix /api lagi karena sudah di base url)
      await DioClient.dio.post('/order/${widget.orderId}/rating', data: {
        'rating': _rating,
        'ulasan': _ulasanController.text.trim(),
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Rating berhasil dikirim!")));
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Gagal: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Beri Rating")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text("Bagaimana layanan teknisi kami?",
                style: TextStyle(fontSize: 16)),
            Slider(
              value: _rating,
              min: 1,
              max: 5,
              divisions: 4,
              label: _rating.toString(),
              onChanged: (v) => setState(() => _rating = v),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _ulasanController,
              decoration: const InputDecoration(
                  labelText: "Ulasan (opsional)", border: OutlineInputBorder()),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _submitRating,
                child: const Text("KIRIM RATING & BAYAR"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
