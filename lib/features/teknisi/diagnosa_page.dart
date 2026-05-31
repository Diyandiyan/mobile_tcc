import 'package:flutter/material.dart';
import '../../core/network/dio_client.dart';
import '../../core/network/api_endpoints.dart';

class DiagnosaPage extends StatefulWidget {
  final int orderId;
  const DiagnosaPage({super.key, required this.orderId});

  @override
  State<DiagnosaPage> createState() => _DiagnosaPageState();
}

class _DiagnosaPageState extends State<DiagnosaPage> {
  final _hasilController = TextEditingController();
  final _tindakanController = TextEditingController();
  final _biayaController = TextEditingController();
  bool _isLoading = false;

  Future<void> _submitDiagnosa() async {
    setState(() => _isLoading = true);
    try {
      await DioClient.dio.post(
        '${ApiEndpoints.orders}/${widget.orderId}/diagnosa',
        data: {
          'hasil_diagnosa': _hasilController.text.trim(),
          'tindakan_perbaikan': _tindakanController.text.trim(),
          'biaya_jasa': double.tryParse(_biayaController.text.trim()) ?? 0.0,
        },
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Diagnosa berhasil dikirim')));
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Gagal mengirim: $e')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Input Diagnosa Kerusakan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
                controller: _hasilController,
                decoration: const InputDecoration(
                    labelText: 'Hasil Diagnosa', border: OutlineInputBorder()),
                maxLines: 3),
            const SizedBox(height: 16),
            TextField(
                controller: _tindakanController,
                decoration: const InputDecoration(
                    labelText: 'Tindakan Perbaikan',
                    border: OutlineInputBorder()),
                maxLines: 3),
            const SizedBox(height: 16),
            TextField(
                controller: _biayaController,
                decoration: const InputDecoration(
                    labelText: 'Biaya Jasa (Rp)', border: OutlineInputBorder()),
                keyboardType: TextInputType.number),
            const SizedBox(height: 24),
            _isLoading
                ? const CircularProgressIndicator()
                : SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                        onPressed: _submitDiagnosa,
                        child: const Text('SIMPAN DIAGNOSA')),
                  ),
          ],
        ),
      ),
    );
  }
}
