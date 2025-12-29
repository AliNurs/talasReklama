import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:talas_jarnama/app/app.dart';
import 'package:talas_jarnama/core/scope/app_scope.dart';
import 'package:talas_jarnama/firebase_options.dart';

import 'injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await init(); // Dependency Injection GetIt
  runApp(AppScope(child: const MyApp()));
}
