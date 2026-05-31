class LayananModel {
  final int id;
  final String nama;
  final String kategori;
  final String? deskripsi; // Nullable
  final double hargaMinimum;

  LayananModel(
      {required this.id,
      required this.nama,
      required this.kategori,
      this.deskripsi,
      required this.hargaMinimum});

  factory LayananModel.fromJson(Map<String, dynamic> json) {
    // Fungsi pembantu untuk mengubah String "20000" atau angka 20000 menjadi double
    double parseDouble(dynamic value) {
      if (value is num) return value.toDouble();
      if (value is String) return double.tryParse(value) ?? 0.0;
      return 0.0;
    }

    return LayananModel(
      id: (json['id'] as num).toInt(), // Pastikan ID juga angka
      nama: json['nama'] ?? 'Tanpa Nama',
      kategori: json['kategori'] ?? '-',
      deskripsi: json['deskripsi'],
      hargaMinimum: parseDouble(json['harga_minimum']),
    );
  }
}
