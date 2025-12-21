import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:flutter_bloc/flutter_bloc.dart';
=======
>>>>>>> d1db69b760bfc0ede76170331fb3185313db834e
import 'package:talas_jarnama/routes/go_router.dart';
import 'package:talas_jarnama/features/home/presentation/cubit/home_cubit.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeCubit>(
          create: (context) =>
              HomeCubit()..fetchAds(), // HomePage ачылганда маалыматты жүктөө
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: goRouter,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        ),
      ),
=======
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: goRouter,
      theme: ThemeData(),
>>>>>>> d1db69b760bfc0ede76170331fb3185313db834e
    );
  }
}
