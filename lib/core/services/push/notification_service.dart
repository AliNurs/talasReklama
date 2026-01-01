import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:talas_jarnama/core/services/constant/notification_constants.dart';
import 'package:talas_jarnama/routes/go_router.dart';

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();
  factory NotificationService() => instance;

  final FlutterLocalNotificationsPlugin _fln =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;

    const android = AndroidInitializationSettings(
      NotificationConstants.androidIcon,
    );

    const ios = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const settings = InitializationSettings(android: android, iOS: ios);

    await _fln.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTap,
      onDidReceiveBackgroundNotificationResponse: _onBackgroundNotificationTap,
    );

    await _createNotificationChannel();

    _initialized = true;
    if (kDebugMode) {
      print('✅ NotificationService initialized');
    }
  }

  Future<void> _createNotificationChannel() async {
    const channel = AndroidNotificationChannel(
      NotificationConstants.channelId,
      NotificationConstants.channelName,
      description: NotificationConstants.channelDesc,
      importance: Importance.max,
    );

    await _fln
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }

  Future<void> showFromRemoteMessage(RemoteMessage message) async {
    final notification = message.notification;
    final data = message.data;

    final title = _extractTitle(notification, data);
    final body = _extractBody(notification, data);

    await show(title: title, body: body, data: data);
  }

  Future<void> show({
    required String title,
    required String body,
    Map<String, dynamic>? data,
    int? id,
  }) async {
    final notificationId = id ?? DateTime.now().millisecondsSinceEpoch ~/ 1000;

    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        NotificationConstants.channelId,
        NotificationConstants.channelName,
        channelDescription: NotificationConstants.channelDesc,
        importance: Importance.max,
        priority: Priority.high,
        icon: NotificationConstants.androidIcon,
        styleInformation: const BigTextStyleInformation(''),
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );

    await _fln.show(
      notificationId,
      title,
      body,
      details,
      payload: data != null ? jsonEncode(data) : null,
    );

    if (kDebugMode) {
      print('📬 Notification shown: $title');
    }
  }

  void _onNotificationTap(NotificationResponse response) {
    final payload = response.payload;
    if (payload?.isNotEmpty ?? false) {
      _handlePayload(payload!);
    }
  }

  @pragma('vm:entry-point')
  static void _onBackgroundNotificationTap(NotificationResponse response) {
    final payload = response.payload;
    if (payload?.isNotEmpty ?? false) {
      NotificationService.instance._handlePayload(payload!);
    }
  }

  void _handlePayload(String payload) {
    try {
      final data = jsonDecode(payload) as Map<String, dynamic>;
      final route = _extractRoute(data);

      if (route != null && route.isNotEmpty) {
        goRouter.go(route);
        if (kDebugMode) {
          print('🔀 Navigating to: $route');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Payload parse error: $e');
      }
    }
  }

  String _extractTitle(
    RemoteNotification? notification,
    Map<String, dynamic> data,
  ) {
    if (notification?.title?.isNotEmpty ?? false) {
      return notification!.title!;
    }
    if (data['title']?.toString().isNotEmpty ?? false) {
      return data['title'].toString();
    }
    return NotificationConstants.defaultTitle;
  }

  String _extractBody(
    RemoteNotification? notification,
    Map<String, dynamic> data,
  ) {
    if (notification?.body?.isNotEmpty ?? false) {
      return notification!.body!;
    }
    if (data['body']?.toString().isNotEmpty ?? false) {
      return data['body'].toString();
    }
    return NotificationConstants.defaultBody;
  }

  String? _extractRoute(Map<String, dynamic> data) {
    final route = data[NotificationConstants.routeKey]?.toString();
    if (route?.isNotEmpty ?? false) {
      return route;
    }

    final deepLink = data[NotificationConstants.deepLinkKey]?.toString();
    if (deepLink?.isNotEmpty ?? false) {
      return deepLink;
    }

    return null;
  }
}
