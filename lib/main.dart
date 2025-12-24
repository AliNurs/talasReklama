import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:talas_jarnama/app/app.dart';
import 'package:talas_jarnama/firebase_options.dart';
import 'injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await init();
  runApp(const MyApp());
}
