import 'dart:io';

import 'package:BWC/constant/common_imports.dart';

class NotificationService {
  Future<void> initializeAwesomeNotifications() async {
    AwesomeNotifications().initialize(
      'resource://drawable/ic_launcher',
      [
        NotificationChannel(
          channelKey: 'basic_channel',
          channelName: 'Basic Notifications',
          channelDescription: 'Notification channel for basic tests',
          // defaultColor: const Color(0xFF9D50DD),
          // ledColor: const Color(0xFF9D50DD),
          defaultColor: Colors.white,
          ledColor: Colors.white,
          importance: NotificationImportance.High,
          channelShowBadge: true,
          icon: 'resource://drawable/ic_launcher',
        ),
      ],
    );
    print("Notification channel 'basic_channel' initialized");
  }

  // Request notification permission
  Future<void> requestNotificationPermission() async {
    bool isAllowed = await AwesomeNotifications().isNotificationAllowed();
    if (!isAllowed) {
      await AwesomeNotifications().requestPermissionToSendNotifications();
    }
  }

  // Display notification (for foreground and background)
  Future<void> showNotification(RemoteMessage message) async {
    String channelKey = 'basic_channel';

    // Print notification details for debugging
    print(
        "Notification:📩📩📩 ${message.notification?.title} ${message.notification?.body}");

    AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        channelKey: channelKey,
        title: message.notification?.title ?? 'New Notification',
        body: message.notification?.body ?? 'You have received a new message.',
        notificationLayout: NotificationLayout.BigPicture,
        bigPicture: message.notification?.android?.imageUrl ?? '',
        icon: 'resource://drawable/ic_launcher',
        fullScreenIntent: true,
        displayOnForeground: true,
        wakeUpScreen: true,
        displayOnBackground: true,
        category: NotificationCategory.Message,
      ),
    );
  }

  // Background message handler
  Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
    await Firebase.initializeApp();
    showNotification(message);
  }
}

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Future<void> initializeFirebase() async {
    try {

      print("🔥 Initializing Firebase Notifications");

      // Register background message handler (MUST be set BEFORE calling Firebase methods)
      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

      // Ensure APNS token is available before requesting FCM token (iOS only)
      if (Platform.isIOS) {
        String? apnsToken = await _messaging.getAPNSToken();
        if (apnsToken == null) {
          print("🚨 APNS Token not available yet.");
          return;
        }
        print("✅ APNS Token Retrieved: $apnsToken");
      }

      // Request permission for notifications
      NotificationSettings settings = await _messaging.requestPermission();
      if (settings.authorizationStatus != AuthorizationStatus.authorized) {
        print("🚨 Notifications not authorized by user.");
        return;
      }

      // Get FCM token
      String? fcmToken = await _messaging.getToken();
      print("✅ FCM Token: $fcmToken");
    } catch (e) {
      print("❌ Error initializing Firebase: $e");
    }
  }
}

/// Background message handler (Must be a top-level function)
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("📩 Background Notification: ${message.notification?.title} - ${message.notification?.body}");
}
