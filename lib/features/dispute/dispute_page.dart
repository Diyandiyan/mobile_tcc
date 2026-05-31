import 'package:flutter/material.dart';
import '../../services/dispute_service.dart';

class DisputePage extends StatefulWidget {
  final int orderId;
  const DisputePage({super.key, required this.orderId});

  @override
  State<DisputePage> createState() => _DisputePageState();
}

class _DisputePageState extends State<DisputePage> {
  final _alasanController = TextEditingController();
  final _deskripsiController = TextEditingController();
  final DisputeService _disputeService = DisputeService();
  bool _isLoading = false;

  void _submitDispute() async {
    setState(() => _isLoading = true);
    try {
      await _disputeService.ajukanDispute({
        'order_id': widget.orderId,
        'alasan': _alasanController.text.trim(),
        'deskripsi': _deskripsiController.text.trim(),
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Komplain berhasil diajukan')));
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
      appBar: AppBar(title: const Text('Ajukan Komplain')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
                controller: _alasanController,
                decoration: const InputDecoration(
                    labelText: 'Alasan Utama', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(
                controller: _deskripsiController,
                decoration: const InputDecoration(
                    labelText: 'Deskripsi Detail',
                    border: OutlineInputBorder()),
                maxLines: 4),
            const SizedBox(height: 24),
            _isLoading
                ? const CircularProgressIndicator()
                : SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red),
                        onPressed: _submitDispute,
                        child: const Text('KIRIM KOMPLAIN')),
                  ),
          ],
        ),
      ),
    );
  }
}
