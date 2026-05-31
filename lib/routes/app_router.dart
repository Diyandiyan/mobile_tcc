import 'package:flutter/material.dart';
import '../features/auth/login_page.dart';
import '../features/home/home_page.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case '/home':
        final role = settings.arguments as String? ?? 'customer'; 
        return MaterialPageRoute(builder: (_) => HomePage(role: role));
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Halaman tidak ditemukan')),
          ),
        );
    }
  }
}
