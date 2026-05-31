import 'package:flutter/material.dart';
import '../../services/teknisi_service.dart';

class TugasDetailPage extends StatefulWidget {
  final Map<String, dynamic> tugas;
  const TugasDetailPage({super.key, required this.tugas});

  @override
  State<TugasDetailPage> createState() => _TugasDetailPageState();
}

class _TugasDetailPageState extends State<TugasDetailPage> {
  final TeknisiService _service = TeknisiService();
  bool _isLoading = false;

  void _handleUpdate(String status) async {
    setState(() => _isLoading = true);
    bool success = await _service.updateStatus(widget.tugas['id'], status);
    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Status berhasil diupdate ke: $status")),
      );
      Navigator.pop(
          context, true); // Kembali dengan hasil true untuk refresh list
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Gagal mengupdate status")),
      );
    }
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Order #${widget.tugas['id']}")),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoTile(
                      "Layanan", widget.tugas['nama_service'] ?? '-'),
                  _buildInfoTile(
                      "Status", widget.tugas['status']?.toUpperCase() ?? '-'),
                  _buildInfoTile(
                      "Customer", widget.tugas['customer_name'] ?? '-'),
                  _buildInfoTile(
                      "Alamat", widget.tugas['alamat_servis'] ?? '-'),
                  const SizedBox(height: 16),
                  const Text("Keluhan / Kerusakan:",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(widget.tugas['deskripsi_kerusakan'] ??
                        'Tidak ada deskripsi'),
                  ),
                  const SizedBox(height: 24),
                  // Tombol Aksi
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _handleUpdate('in_progress'),
                          child: const Text("MULAI PERBAIKAN"),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green),
                          onPressed: () => _handleUpdate('complete'),
                          child: const Text("SELESAI",
                              style: TextStyle(color: Colors.white)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          Text(value,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
