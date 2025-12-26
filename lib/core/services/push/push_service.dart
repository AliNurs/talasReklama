import 'dart:async';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:talas_jarnama/core/services/constant/notification_constants.dart';
import 'package:talas_jarnama/features/auth/domain/entities/device/device_entity.dart';
import 'package:talas_jarnama/features/auth/domain/usecases/device/register_device_usecase.dart';
import 'package:talas_jarnama/injection_container.dart';
import 'package:talas_jarnama/routes/go_router.dart';
import 'notification_service.dart';

class PushService {
  PushService._();

  static final PushService instance = PushService._();
  factory PushService() => instance;

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  StreamSubscription<RemoteMessage>? _foregroundSubscription;
  StreamSubscription<String>? _tokenRefreshSubscription;

  bool _initialized = false;
  String? _currentToken;

  Future<void> init() async {
    if (_initialized) {
      if (kDebugMode) {
        print('⚠️ PushService already initialized');
      }
      return;
    }

    await _requestPermission();

    await _setForegroundOptions();

    await _getInitialToken();

    _listenToForegroundMessages();

    _listenToMessageOpenedApp();

    await _handleInitialMessage();

    _listenToTokenRefresh();

    _initialized = true;

    if (kDebugMode) {
      print('✅ PushService initialized');
    }
  }

  Future<void> _requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    if (kDebugMode) {
      print('🔔 FCM Permission: ${settings.authorizationStatus}');
    }
  }

  Future<void> _setForegroundOptions() async {
    await _messaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  Future<void> _getInitialToken() async {
    try {
      await Future.delayed(const Duration(seconds: 3));
      _currentToken = await _messaging.getToken();
      if (kDebugMode) {
        print('🔑 FCM Token: $_currentToken');
      }
      await registerOnServer();
    } catch (e) {
      if (kDebugMode) {
        print('❌ Failed to get FCM token: $e');
      }
    }
  }

  Future<void> registerOnServer() async {
    try {
      final token = _currentToken ?? await _messaging.getToken();

      if (token == null || token.isEmpty) {
        if (kDebugMode) print('⚠️ FCM token is null, skipping registration');
        return;
      }

      final platform = defaultTargetPlatform == TargetPlatform.iOS
          ? 'ios'
          : 'android';

      final device = DeviceEntity(token: token, deviceType: platform);

      final result = await sl<RegisterDeviceUseCase>().call(device);

      result.fold(
        (failure) {
          if (kDebugMode)
            print('❌ FCM register on server failed: ${failure.message}');
        },
        (_) {
          if (kDebugMode)
            print('✅ FCM registered on server successfully [$platform]');
        },
      );
    } catch (e) {
      if (kDebugMode)
        print('Unexpected error during FCM server registration: $e');
    }
  }

  void _listenToForegroundMessages() {
    _foregroundSubscription = FirebaseMessaging.onMessage.listen(
      (message) async {
        if (kDebugMode) {
          print('📬 Foreground message received: ${message.data}');
        }
        await NotificationService.instance.showFromRemoteMessage(message);
      },
      onError: (error) {
        if (kDebugMode) {
          print('❌ Foreground message error: $error');
        }
      },
    );
  }

  void _listenToMessageOpenedApp() {
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      if (kDebugMode) {
        print('📭 Message opened app: ${message.data}');
      }
      _navigateFromMessage(message);
    });
  }

  Future<void> _handleInitialMessage() async {
    final message = await _messaging.getInitialMessage();
    if (message != null) {
      if (kDebugMode) {
        print('📮 Initial message: ${message.data}');
      }
      _navigateFromMessage(message);
    }
  }

  void _listenToTokenRefresh() {
    _tokenRefreshSubscription = _messaging.onTokenRefresh.listen(
      (newToken) {
        _currentToken = newToken;
        if (kDebugMode) {
          print('🔁 Token refreshed: $newToken');
        }
      },
      onError: (error) {
        if (kDebugMode) {
          print('❌ Token refresh error: $error');
        }
      },
    );
  }

  void _navigateFromMessage(RemoteMessage message) {
    final route = _extractRoute(message.data);
    if (route != null && route.isNotEmpty) {
      goRouter.go(route);
      if (kDebugMode) {
        print('🔀 Navigating to: $route');
      }
    }
  }

  /// Route алуу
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

  String? get currentToken => _currentToken;

  Future<String?> getToken() async {
    if (_currentToken != null) return _currentToken;

    try {
      _currentToken = await _messaging.getToken();
      return _currentToken;
    } catch (e) {
      if (kDebugMode) {
        print('❌ Failed to get token: $e');
      }
      return null;
    }
  }

  Future<void> subscribeToTopic(String topic) async {
    try {
      await _messaging.subscribeToTopic(topic);
      if (kDebugMode) {
        print('✅ Subscribed to topic: $topic');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Failed to subscribe to topic: $e');
      }
    }
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _messaging.unsubscribeFromTopic(topic);
      if (kDebugMode) {
        print('✅ Unsubscribed from topic: $topic');
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Failed to unsubscribe from topic: $e');
      }
    }
  }

  Future<void> dispose() async {
    await _foregroundSubscription?.cancel();
    await _tokenRefreshSubscription?.cancel();
    _initialized = false;
    if (kDebugMode) {
      print('🛑 PushService disposed');
    }
  }
}
