import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifikasi')),
      body: ListView.builder(
        itemCount: 5, // Contoh dummy data
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.notifications, color: Colors.blue),
              title: Text('Pemberitahuan ${index + 1}',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle:
                  const Text('Pesanan Anda sedang diproses oleh teknisi.'),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }
}
