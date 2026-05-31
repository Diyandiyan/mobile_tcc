class OrderModel {
  final int id;
  final String orderCode;
  final String status;
  final String jadwalTanggal;
  final String alamatServis;
  final String deskripsiKerusakan;

  OrderModel({
    required this.id, 
    required this.orderCode, 
    required this.status,
    required this.jadwalTanggal,
    required this.alamatServis,
    required this.deskripsiKerusakan,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      orderCode: json['order_code'] ?? 'N/A',
      status: json['status'] ?? 'Pending',
      jadwalTanggal: json['jadwal_tanggal'] ?? '-',
      alamatServis: json['alamat_servis'] ?? '-',
      deskripsiKerusakan: json['deskripsi_kerusakan'] ?? '-',
    );
  }
}