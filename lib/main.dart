import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:talas_jarnama/app/app.dart';
import 'package:talas_jarnama/core/services/push/notification_service.dart';
import 'package:talas_jarnama/core/services/push/push_service.dart';
import 'package:talas_jarnama/firebase_options.dart';
import 'package:talas_jarnama/injection_container.dart' as di;

import 'app/scope/app_scope.dart';

@pragma('vm:entry-point')
Future<void> _bgHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

Future<void> initPushServices() async {
  await di.sl<PushService>().init();
  await di.sl<NotificationService>().init();
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(_bgHandler);
  await di.init();
  await initPushServices();
  runApp(AppScope(child: const MyApp()));
}
