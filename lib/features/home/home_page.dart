import 'package:flutter/material.dart';
import 'package:marketplace_mobile/features/notification/notification_page.dart';
import 'package:marketplace_mobile/features/teknisi/tugas_page.dart';
import '../../features/layanan/layanan_page.dart';
import '../../features/order/antrean_order_page.dart';
import '../../features/profile/profile_page.dart';

class HomePage extends StatefulWidget {
  final String role; 
  const HomePage({super.key, required this.role}); 

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  // 1. Definisikan halaman secara dinamis berdasarkan role
  List<Widget> get _pages {
    if (widget.role.trim().toLowerCase() == 'teknisi') {
      return [
        const TugasPage(), // Halaman khusus teknisi
        const ProfilePage(),
      ];
    }
    // Default untuk customer
    return [
      const LayananPage(),
      const AntreanOrderPage(),
      const NotificationPage(),
      const ProfilePage(),
    ];
  }

  // 2. Definisikan item navigasi secara dinamis
  List<BottomNavigationBarItem> get _navItems {
    if (widget.role.trim().toLowerCase() == 'teknisi') {
      return const [
        BottomNavigationBarItem(icon: Icon(Icons.work), label: 'Tugas'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
      ];
    }
    return const [
      BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Layanan'),
      BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Pesanan'),
      BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifikasi'),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final pages = _pages;
    final navItems = _navItems;

    // Pastikan index tetap valid jika pindah role
    if (_currentIndex >= pages.length) _currentIndex = 0;

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: navItems,
      ),
    );
  }
}