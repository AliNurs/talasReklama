import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/device_cubit.dart';
import 'package:talas_jarnama/features/detail/presentation/pages/detail_page.dart';
import 'package:talas_jarnama/features/details/presentation/pages/details_page.dart';
import 'package:talas_jarnama/features/favorites/presentation/pages/empty_favorite_page.dart';
import 'package:talas_jarnama/features/favorites/presentation/pages/favorite_page.dart';

import 'package:talas_jarnama/features/profile/presentation/bloc/profile_cubit.dart';

import 'package:talas_jarnama/features/basket/presentation/cubit/basket_cubit.dart';
import 'package:talas_jarnama/features/home/presentation/cubit/home_cubit.dart';

import 'package:talas_jarnama/injection_container.dart' as di;
import 'package:talas_jarnama/routes/go_router.dart';

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider<HomeCubit>(create: (_) => di.sl<HomeCubit>()..fetchAds()),

//         BlocProvider<AuthCubit>(
//           create: (_) => di.sl<AuthCubit>()..checkAuthStatus(),
//         ),

//         BlocProvider<DeviceCubit>(
//           create: (_) => di.sl<DeviceCubit>(),
//           lazy: true,
//         ),

//         BlocProvider<ProfileCubit>(create: (_) => di.sl<ProfileCubit>()),
//         BlocProvider(create: (_) => BasketCubit()..loadBasket()),
//       ],
//       child: MaterialApp.router(
//         debugShowCheckedModeBanner: false,
//         routerConfig: goRouter,
//         title: 'Talas Reklama',
//         theme: ThemeData(
//           colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//           useMaterial3: true,
//         ),
//       ),
//     );
//   }
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeCubit>(create: (_) => di.sl<HomeCubit>()..fetchAds()),

        BlocProvider<AuthCubit>(
          create: (_) => di.sl<AuthCubit>()..checkAuthStatus(),
        ),

        BlocProvider<DeviceCubit>(
          create: (_) => di.sl<DeviceCubit>(),
          lazy: true,
        ),

        BlocProvider<ProfileCubit>(create: (_) => di.sl<ProfileCubit>()),
        BlocProvider(create: (_) => BasketCubit()..loadBasket()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        title: 'Talas Reklama',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: DetailsPage(),
      ),
    );
  }
}
