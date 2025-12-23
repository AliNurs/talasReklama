// import 'package:flutter/material.dart';
// import 'package:talas_jarnama/routes/go_router.dart';

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp.router(
//       debugShowCheckedModeBanner: false,
//       routerConfig: goRouter,
      
//       theme: ThemeData(),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/registration_page.dart';
import 'package:talas_jarnama/routes/go_router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const RegistrationPage(),
      theme: ThemeData(),
    );
  }
}

