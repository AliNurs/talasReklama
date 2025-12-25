import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/auth_wrapper_page.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/entry_page.dart';

import 'package:talas_jarnama/features/auth/presentation/pages/login_page.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/register_phone.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/registration_page.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/sms_page.dart';

import 'package:talas_jarnama/features/create_ad/presentation/pages/create_ad_page.dart';
import 'package:talas_jarnama/features/detail/presentation/pages/detail_page.dart';
import 'package:talas_jarnama/features/basket/presentation/pages/basket_page.dart';
import 'package:talas_jarnama/features/home/presentation/pages/home_page.dart';
import 'package:talas_jarnama/features/main/presentation/pages/main_nav_bar.dart';
import 'package:talas_jarnama/features/onboarding/presentation/%D1%81ubit/onboarding_cubit.dart';
import 'package:talas_jarnama/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:talas_jarnama/features/onboarding/presentation/pages/splash_page.dart';
<<<<<<< HEAD
import 'package:talas_jarnama/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:talas_jarnama/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:talas_jarnama/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:talas_jarnama/features/profile/presentation/pages/notification_page.dart';
import 'package:talas_jarnama/features/profile/presentation/pages/profile_page.dart';
=======
import 'package:talas_jarnama/features/search/presentation/pages/search_page.dart';
>>>>>>> 4e4063d3efd1413ef7e46008d44be9316c7fe338
import 'package:talas_jarnama/injection_container.dart';

final GoRouter goRouter = GoRouter(
  initialLocation: '/splash',

  routes: [
    GoRoute(path: '/splash', builder: (context, state) => const SplashPage()),

    GoRoute(
      path: '/onboarding',
      builder: (context, state) => BlocProvider(
        create: (_) => sl<OnboardingCubit>(),
        child: const OnboardingPage(),
      ),
    ),
    GoRoute(
      path: '/registerphone',
      builder: (context, state) => BlocProvider(
        // sl<AuthCubit>() өзү автоматтык түрдө sendCodeUsecase-ти ичине салып алат
        create: (_) => sl<AuthCubit>(),
        child: const RegisterPhone(),
      ),
    ),
    GoRoute(
      path: '/auth_wrapper',
      builder: (context, state) => const AuthWrapperPage(),
    ),

    GoRoute(path: '/entry', builder: (context, state) => const EntryPage()),
    GoRoute(
  path: '/sms',
  builder: (context, state) => BlocProvider.value(
    value: context.read<AuthCubit>(),
    child: SmsPage(),
  ),
),


    GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
    GoRoute(path: '/detail', builder: (context, state) => const DetailPage()),

   GoRoute(
  path: '/registration',
  builder: (context, state) => BlocProvider(
    create: (_) => sl<AuthCubit>(),
    child: RegistrationPage(),
  ),
),


    GoRoute(path: '/forgot', builder: (context, state) => const EntryPage()),

    GoRoute(path: '/home', builder: (context, state) => const HomePage()),

    GoRoute(
      path: '/main_nav_bar',
      builder: (context, state) => const MainNavBar(),
    ),

<<<<<<< HEAD
    // Profile routes
    GoRoute(
      path: '/profile',
      builder: (context, state) => BlocProvider(
        create: (_) => sl<ProfileCubit>()..loadProfile(),
        child: const ProfilePage(),
      ),
    ),
  
    GoRoute(
      path: '/edit-profile',
      builder: (context, state) => EditProfilePage(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => NotificationPage(),
=======
    GoRoute(path: '/home', builder: (context, state) => const HomePage()),
    GoRoute(path: '/search', builder: (context, state) => const SearchPage()),
    GoRoute(path: '/basket', builder: (context, state) => const BasketPage()),
    GoRoute(
      path: '/createadpage',
      builder: (context, state) => const CreateAdPage(),
>>>>>>> 4e4063d3efd1413ef7e46008d44be9316c7fe338
    ),
  ],
);
