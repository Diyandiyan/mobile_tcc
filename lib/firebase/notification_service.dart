import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  Future<void> initNotifications() async {
    NotificationSettings settings = await _fcm.requestPermission();

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      String? token = await _fcm.getToken();
      print("FCM Token: $token");
      // TODO: Kirim token ini ke backend Cloud Run melalui endpoint update FCM
    }

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Notifikasi masuk: ${message.notification?.title}');
    });
  }
}
