import 'package:flutter/foundation.dart';

class NotificationService {
  static Future<void> init() async {
    // Pour le web on ne fait rien
  }

  // 🔔 Notification simple
  static Future<void> showNotification(String title, String body) async {
    if (kIsWeb) {
      print("NOTIFICATION: $title - $body");
      return;
    }

    // (plus tard ici on mettra Android/iOS)
  }

  // ⏰ Notification programmée (RDV)
  static Future<void> scheduleNotification(
    String title,
    String body,
    DateTime dateTime,
  ) async {
    if (kIsWeb) {
      print("SCHEDULED NOTIFICATION: $title - $body à $dateTime");
      return;
    }

    // (plus tard ici on mettra vraie notification Android)
  }
}
