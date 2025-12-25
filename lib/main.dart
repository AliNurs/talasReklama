import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:talas_jarnama/app/app.dart';
import 'package:talas_jarnama/firebase_options.dart';
import 'package:talas_jarnama/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await di.init();
  runApp(const MyApp());
}
