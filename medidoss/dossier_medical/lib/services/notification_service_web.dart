class NotificationService {
  static Future<void> init() async {
    print("Web init");
  }

  static Future<void> showNotification(String title, String body) async {
    print("WEB NOTIFICATION: $title - $body");
  }

  static Future<void> scheduleNotification(
      String title, String body, DateTime date) async {
    print("WEB SCHEDULED: $title - $body - $date");
  }
}