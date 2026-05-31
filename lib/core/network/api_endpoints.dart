class ApiEndpoints {
  static const String baseUrl = 'https://backend-marketplace-344609541672.asia-southeast2.run.app/api';

  static const String login = '/auth/login';
  static const String register = '/auth/register';
  
  // Ubah menjadi /order (tanpa 's') agar cocok dengan app.js
  static const String orders = '/order/antrean';
  
  static const String teknisi = '/teknisi';
  static const String layanan = '/layanan';
  static const String pembayaran = '/pembayaran';
  
  // Ubah menjadi /order/buat agar cocok dengan app.js
  static const String createOrder = '/order/buat'; 
  
}