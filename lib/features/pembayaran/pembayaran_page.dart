import 'package:flutter/material.dart';
import '../../services/pembayaran_service.dart';

class PembayaranPage extends StatefulWidget {
  final int orderId;
  final double nominal;

  const PembayaranPage(
      {super.key, required this.orderId, required this.nominal});

  @override
  State<PembayaranPage> createState() => _PembayaranPageState();
}

class _PembayaranPageState extends State<PembayaranPage> {
  final _metodeController = TextEditingController();
  final PembayaranService _pembayaranService = PembayaranService();
  bool _isLoading = false;

  void _submitPembayaran() async {
    setState(() => _isLoading = true);
    try {
      await _pembayaranService.createPembayaran({
        'order_id': widget.orderId,
        'jumlah': widget.nominal,
        'metode': _metodeController.text
            .trim()
            .toLowerCase(), // contoh: transfer, cash
      });
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Pembayaran diproses')));
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pembayaran')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Total Tagihan: Rp ${widget.nominal.toInt()}',
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            TextField(
              controller: _metodeController,
              decoration: const InputDecoration(
                  labelText: 'Metode (transfer/cash/ewallet)',
                  border: OutlineInputBorder()),
            ),
            const SizedBox(height: 24),
            _isLoading
                ? const CircularProgressIndicator()
                : SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                        onPressed: _submitPembayaran,
                        child: const Text('KONFIRMASI BAYAR')),
                  ),
          ],
        ),
      ),
    );
  }
}
