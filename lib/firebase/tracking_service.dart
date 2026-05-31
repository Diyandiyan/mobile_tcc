import 'package:cloud_firestore/cloud_firestore.dart';

class TrackingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<DocumentSnapshot> listenLokasiTeknisi(String teknisiId) {
    return _firestore.collection('tracking_teknisi').doc(teknisiId).snapshots();
  }

  Future<void> updateLokasiTeknisi(
      String teknisiId, String orderId, double lat, double lng) async {
    await _firestore.collection('tracking_teknisi').doc(teknisiId).set({
      'order_id': orderId,
      'latitude': lat,
      'longitude': lng,
      'is_online': true,
      'updated_at': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
