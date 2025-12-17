import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/forgot_password.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/home_page.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/login_page.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/registration_page.dart';
import 'package:talas_jarnama/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:talas_jarnama/features/onboarding/splash_page.dart';

final GoRouter goRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingPage(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/registration',
      builder: (context, state) => const RegistrationPage(),
    ),

    GoRoute(
      path: '/forgot',
      builder: (context, state) => const ForgotPassword(),
    ),

    GoRoute(
      path: '/home',
      builder: (context, state) => const HomePage(),
    ),
  ],
);
