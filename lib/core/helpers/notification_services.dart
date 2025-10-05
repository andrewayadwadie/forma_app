// ignore_for_file: depend_on_referenced_packages

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

@pragma('vm:entry-point')
Future<void> onDidReceiveNotificationResponse(
    NotificationResponse notificationResponse) async {
  // This is triggered when the user taps a notification while the app is in foreground or background
  if (kDebugMode) {
    print('Notification clicked with payload: ${notificationResponse.payload}');
  }
}

@pragma('vm:entry-point')
void handleAppOpenFromTerminatedState() async {
  // When the app is opened from a terminated state via notification tap
  RemoteMessage? initialMessage =
      await FirebaseMessaging.instance.getInitialMessage();

  if (initialMessage != null) {
    if (kDebugMode) {
      print(
          "App opened from terminated state by notification with data: ${initialMessage.data}");
    }
    // You can navigate to a specific screen based on the data here
  }

  // When the app is opened from a background state via notification tap
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    if (kDebugMode) {
      print(
          "App opened from background state by notification with data: ${message.data}");
    }
  });
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (message.notification != null) {
    NotificationServices().showLocalNotification(message);
  }
}

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

class NotificationServices {
  static init() async {
    FirebaseMessaging.onMessage.listen(_firebaseMessagingBackgroundHandler);
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings =
        InitializationSettings(
            android: initializationSettingsAndroid,
            iOS: DarwinInitializationSettings());

    await flutterLocalNotificationsPlugin.initialize(initializationSettings,
        onDidReceiveNotificationResponse: onDidReceiveNotificationResponse,
        onDidReceiveBackgroundNotificationResponse:
            onDidReceiveNotificationResponse);

    // Handle notification if the app was launched by tapping on a notification
    final NotificationAppLaunchDetails? notificationAppLaunchDetails =
        await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();

    if (notificationAppLaunchDetails != null &&
        notificationAppLaunchDetails.didNotificationLaunchApp) {
      // Get the payload from the notification that launched the app
      final String? payload =
          notificationAppLaunchDetails.notificationResponse?.payload;

      // Handle the payload, for example, navigate to the relevant screen
      if (payload != null) {
        if (kDebugMode) {
          print('App launched by notification tap with: $payload');
        }
      }
    }

    // Handle background notification click when app is terminated
    handleAppOpenFromTerminatedState();
  }

  static cancelAllNotifications() async {
    await flutterLocalNotificationsPlugin.cancelAll();
  }

  static Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime dateTime,
  }) async {
    try {
      tz.initializeTimeZones();

      final tz.TZDateTime scheduledDate =
          tz.TZDateTime.from(dateTime, tz.local);

      const AndroidNotificationDetails androidPlatformChannelSpecifics =
          AndroidNotificationDetails(
        'tellme_reminder_channel',
        'tellme reminder',
        channelDescription: "tellme reminder",
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
      );

      const NotificationDetails platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics,
        iOS: DarwinNotificationDetails(),
      );

      // Pass the listId as the payload for the notification
      await flutterLocalNotificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        scheduledDate,
        platformChannelSpecifics,

        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: id.toString(), // Pass the listId or custom data as payload
      );
    } catch (e) {
      if (kDebugMode) {
        print("Error scheduling notification: $e");
      }
    }
  }

  void showLocalNotification(RemoteMessage notification) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'tellme_reminder_channel',
      'tellme reminder',
      channelDescription: "tellme reminder",
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
    );

    const NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);

    await flutterLocalNotificationsPlugin.show(
      int.tryParse(notification.data['listId']) ?? 0,
      notification.notification!.title,
      notification.notification!.body,
      platformChannelSpecifics,
      payload: notification.data['listId'],
    );
  }
}
