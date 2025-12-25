import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:talas_jarnama/features/profile/presentation/pages/profile_page.dart';
=======
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/injection_container.dart';
>>>>>>> 4e4063d3efd1413ef7e46008d44be9316c7fe338
import 'package:talas_jarnama/routes/go_router.dart';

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

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfilePage(),
      theme: ThemeData(),
=======
    return BlocProvider(
      create: (_) => sl<AuthCubit>(),
      child: MaterialApp.router(routerConfig: goRouter),
>>>>>>> 4e4063d3efd1413ef7e46008d44be9316c7fe338
    );
  }
}
