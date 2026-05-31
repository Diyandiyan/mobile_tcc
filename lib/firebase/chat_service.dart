import 'package:cloud_firestore/cloud_firestore.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<QuerySnapshot> getMessages(String orderId) {
    return _firestore
        .collection('chats')
        .doc(orderId)
        .collection('messages')
        .orderBy('sent_at', descending: true)
        .snapshots();
  }

  Future<void> sendMessage(String orderId, String senderId, String senderRole,
      String content) async {
    await _firestore
        .collection('chats')
        .doc(orderId)
        .collection('messages')
        .add({
      'sender_id': senderId,
      'sender_role': senderRole,
      'type': 'text',
      'content': content,
      'is_read': false,
      'sent_at': FieldValue.serverTimestamp(),
    });

    await _firestore.collection('chats').doc(orderId).set({
      'last_message': content,
      'last_message_at': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
