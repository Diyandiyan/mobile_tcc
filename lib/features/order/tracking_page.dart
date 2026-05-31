import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TrackingPage extends StatelessWidget {
  final String orderId;
  final String teknisiId;

  const TrackingPage({
    super.key,
    required this.orderId,
    required this.teknisiId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lacak Teknisi (Realtime)')),
      // StreamBuilder langsung memantau Firestore Collection
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('tracking_teknisi')
            .doc(teknisiId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text('Lokasi teknisi belum tersedia.'));
          }

          var data = snapshot.data!.data() as Map<String, dynamic>;
          double lat = data['latitude'] ?? 0.0;
          double lng = data['longitude'] ?? 0.0;
          bool isOnline = data['is_online'] ?? false;

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.location_on,
                  size: 80,
                  color: isOnline ? Colors.red : Colors.grey,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Posisi Teknisi Saat Ini:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text('Latitude: $lat', style: const TextStyle(fontSize: 16)),
                Text('Longitude: $lng', style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 32),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text(
                    '(Nantinya koordinat ini dihubungkan dengan Google Maps Flutter SDK untuk tampilan visual peta)',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
