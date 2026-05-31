import 'package:flutter/material.dart';
import '../../models/order_model.dart';
import '../../core/network/dio_client.dart';
import '../../core/network/api_endpoints.dart';
import 'diagnosa_page.dart';

class UpdateStatusPage extends StatefulWidget {
  final OrderModel order;
  const UpdateStatusPage({super.key, required this.order});

  @override
  State<UpdateStatusPage> createState() => _UpdateStatusPageState();
}

class _UpdateStatusPageState extends State<UpdateStatusPage> {
  bool _isLoading = false;

  Future<void> _updateStatus(String statusPath) async {
    setState(() => _isLoading = true);
    try {
      await DioClient.dio
          .put('${ApiEndpoints.orders}/${widget.order.id}/$statusPath');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Status berhasil diperbarui')));
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Gagal update: $e')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update ${widget.order.orderCode}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Status Saat Ini: ${widget.order.status.toUpperCase()}',
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue)),
                  const SizedBox(height: 24),
                  ElevatedButton(
                      onPressed: () => _updateStatus('on-the-way'),
                      child: const Text('Menuju Lokasi')),
                  const SizedBox(height: 8),
                  ElevatedButton(
                      onPressed: () => _updateStatus('in-progress'),
                      child: const Text('Mulai Perbaikan')),
                  const SizedBox(height: 8),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green),
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    DiagnosaPage(orderId: widget.order.id)));
                      },
                      child: const Text('Input Diagnosa & Biaya')),
                  const SizedBox(height: 8),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueGrey),
                      onPressed: () => _updateStatus('complete'),
                      child: const Text('Tandai Selesai')),
                ],
              ),
      ),
    );
  }
}
