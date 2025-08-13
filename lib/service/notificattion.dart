import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

@pragma('vm:enter-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await NotificationService.instance.setupFlutterNotification();
  await NotificationService.instance.showNotification(message);
}

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final _messaging = FirebaseMessaging.instance;
  final _localNotifications = FlutterLocalNotificationsPlugin();
  bool _isFlutterLocalNotificationInitilazed = false;

  Future<void> _requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
      announcement: false,
      carPlay: false,
      criticalAlert: false,
    );
    print('Permission Status:${settings.authorizationStatus}');
  }

  Future<void> initialize() async {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    //REQUEST PERMISSION
    await _requestPermission();
    //SETUP MESSAGE HANDLERS
    await _setupMessageHandlers();
    //GET FCM TOKEN
    final token = await _messaging.getToken();
    print('FCM TOKEN HERE : $token');
  }

  Future<void> setupFlutterNotification() async {
    if (_isFlutterLocalNotificationInitilazed) {
      return;
    }
    //----------------------- ANDROID SETUP --------------------------

    const channel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notification',
      description: 'This channel is used for important notification',
      importance: Importance.high,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);

    const InitializationSettingsAndroid = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    //-------------------- IOS SETUP-------------------------------------

    /*final initializationSettingsDarwin = DarwinInitializationSettings(

      onDidReceiveLocalNotification: (id, title, body,payload) async
      {
        //Handle ios foreground notification.
      }
      );*/

    final initializationSettings = InitializationSettings(
      android: InitializationSettingsAndroid,
      //iOS: initializationSettingsDarwin
    );

    ///--------------- FLUTTER NOTIFICATION SETUP ---------------------

    await _localNotifications.initialize(
      initializationSettings,
      onDidReceiveBackgroundNotificationResponse: (details) {
        _isFlutterLocalNotificationInitilazed = true;
      },
    );
  }

  Future<void> showNotification(RemoteMessage message) async {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;
    if (notification == null && android == null) {
      await _localNotifications.show(
        notification.hashCode,
        notification?.title,
        notification?.body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            'high importance channel',
            'High Importance Notifications',
            channelDescription: 'This channel used for important notification.',
            importance: Importance.high,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        payload: message.data.toString(),
      );
    }
  }

  Future<void> _setupMessageHandlers() async {
    ///------------- FOREGROUND MESSAGE -----------------------

    FirebaseMessaging.onMessage.listen((message) {
      showNotification(message);
    });

    ///-------------- BACKGROUND MESSAGE ---------------------
    FirebaseMessaging.onMessageOpenedApp.listen(_handleBackgroundMessage);

    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _handleBackgroundMessage(initialMessage);
    }
  }

  void _handleBackgroundMessage(RemoteMessage message) {
    if (message.data['type'] == 'chat') {
      //Open chat screen
    }
  }
}
