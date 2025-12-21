import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/forgot_password.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/registration_page.dart';
// БУЛ ЖЕРДИ ТЕКШЕР: auth эмес, home болушу керек
import 'package:talas_jarnama/features/home/presentation/pages/home_page.dart';

final GoRouter goRouter = GoRouter(
  // Тиркеме ачылганда дароо Home экранды көрсөтүү үчүн:
  initialLocation: '/home',

  routes: [
    // Home Page маршруту
    GoRoute(path: '/home', builder: (context, state) => const HomePage()),

    // Калган маршруттар (командалаштарың жасап жаткан бөлүктөр)
    GoRoute(
      path: '/registration',
      builder: (context, state) => const RegistrationPage(),
    ),
    GoRoute(
      path: '/forgot',
      builder: (context, state) => const ForgotPassword(),
    ),

    // Эгер логин экраны жок болсо, убактылуу HomePage көрсөтүп турса болот
    GoRoute(path: '/login', builder: (context, state) => const HomePage()),
  ],
);
