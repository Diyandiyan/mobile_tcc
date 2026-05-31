import 'package:flutter/material.dart';
import '../../services/order_service.dart';

class CreateOrderPage extends StatefulWidget {
  final int layananId;

  const CreateOrderPage({super.key, required this.layananId});

  @override
  State<CreateOrderPage> createState() => _CreateOrderPageState();
}

class _CreateOrderPageState extends State<CreateOrderPage> {
  final _alamatController = TextEditingController();
  final _deskripsiController = TextEditingController();
  final _tanggalController = TextEditingController();
  final _waktuController = TextEditingController();
  final OrderService _orderService = OrderService();
  bool _isLoading = false;

  // Fungsi untuk memilih tanggal
  Future<void> _pilihTanggal() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        _tanggalController.text =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  // Fungsi untuk memilih waktu
  Future<void> _pilihWaktu() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _waktuController.text =
            "${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}:00";
      });
    }
  }

  void _submitOrder() async {
    setState(() => _isLoading = true);
    try {
      final success = await _orderService.createOrder({
        'customer_id': 1, // Pastikan ID ini sesuai sistem loginmu
        'layanan_id': widget.layananId,
        'alamat_servis': _alamatController.text.trim(),
        'deskripsi_kerusakan': _deskripsiController.text.trim(),
        'jadwal_tanggal': _tanggalController.text.trim(),
        'jadwal_waktu_mulai': _waktuController.text.trim(),
      });

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pesanan berhasil dibuat!')),
        );
        Navigator.popUntil(context, (route) => route.isFirst);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.toString())));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buat Pesanan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
                controller: _alamatController,
                decoration: const InputDecoration(
                    labelText: 'Alamat Lengkap', border: OutlineInputBorder()),
                maxLines: 2),
            const SizedBox(height: 16),
            TextField(
                controller: _deskripsiController,
                decoration: const InputDecoration(
                    labelText: 'Keluhan/Kerusakan',
                    border: OutlineInputBorder()),
                maxLines: 3),
            const SizedBox(height: 16),
            // Input Tanggal Otomatis
            TextField(
              controller: _tanggalController,
              readOnly: true,
              onTap: _pilihTanggal,
              decoration: const InputDecoration(
                  labelText: 'Tanggal (YYYY-MM-DD)',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today)),
            ),
            const SizedBox(height: 16),
            // Input Waktu Otomatis
            TextField(
              controller: _waktuController,
              readOnly: true,
              onTap: _pilihWaktu,
              decoration: const InputDecoration(
                  labelText: 'Waktu Mulai (HH:MM:SS)',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.access_time)),
            ),
            const SizedBox(height: 24),
            _isLoading
                ? const CircularProgressIndicator()
                : SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                        onPressed: _submitOrder,
                        child: const Text('KIRIM PESANAN')),
                  ),
          ],
        ),
      ),
    );
  }
}
