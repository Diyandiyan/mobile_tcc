import 'package:flutter/material.dart';
import '../../core/network/dio_client.dart';

class TambahLayananPage extends StatefulWidget {
  const TambahLayananPage({super.key});

  @override
  State<TambahLayananPage> createState() => _TambahLayananPageState();
}

class _TambahLayananPageState extends State<TambahLayananPage> {
  final _nama = TextEditingController();
  final _kategori = TextEditingController();
  final _harga = TextEditingController();
  final _deskripsi = TextEditingController();

  void _submit() async {
    try {
      // Hilangkan titik agar jadi angka murni
      String hargaRaw = _harga.text.replaceAll('.', '');

      await DioClient.dio.post('/layanan/admin', data: {
        'nama': _nama.text,
        'kategori': _kategori.text,
        'deskripsi': _deskripsi.text,
        'harga_minimum': int.tryParse(hargaRaw) ?? 0,
        'harga_maksimum': int.tryParse(hargaRaw) ?? 0, // Isi sementara
        'durasi_estimasi_jam': 1, // Isi sementara
      });
      Navigator.pop(context, true);
    } catch (e) {
      print(e); // Cek error detail di Debug Console
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Layanan Baru")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
                controller: _nama,
                decoration: const InputDecoration(labelText: "Nama Layanan")),
            TextField(
                controller: _kategori,
                decoration: const InputDecoration(labelText: "Kategori")),
            TextField(
                controller: _harga,
                decoration: const InputDecoration(labelText: "Harga Minimum"),
                keyboardType: TextInputType.number),
            TextField(
                controller: _deskripsi,
                decoration: const InputDecoration(labelText: "Deskripsi")),
            const SizedBox(height: 20),
            ElevatedButton(
                onPressed: _submit, child: const Text("SIMPAN LAYANAN"))
          ],
        ),
      ),
    );
  }
}
