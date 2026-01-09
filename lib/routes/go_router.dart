import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_state.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/auth_wrapper_page.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/forgotpassword/forgot_password.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/forgotpassword/forgot_password_send_code.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/forgotpassword/password_reset.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/forgotpassword/password_reset_error.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/forgotpassword/password_reset_successful.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/login/entry_page.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/register/register_send_code.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/register/registration_page.dart';
import 'package:talas_jarnama/features/create_ad/presentation/pages/create_ad_page.dart';
import 'package:talas_jarnama/features/home/domain/entities/ad_entity.dart';
import 'package:talas_jarnama/features/home/presentation/screens/home_screen.dart';
import 'package:talas_jarnama/features/main/presentation/pages/main_nav_bar.dart';
import 'package:talas_jarnama/features/onboarding/presentation/%D1%81ubit/onboarding_cubit.dart';
import 'package:talas_jarnama/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:talas_jarnama/features/onboarding/presentation/pages/splash_page.dart';
import 'package:talas_jarnama/features/search/presentation/pages/search_page.dart';
import 'package:talas_jarnama/injection_container.dart';
import 'package:talas_jarnama/routes/go_router_refresh.dart';

import '../features/details/presentation/pages/details_page.dart';
import '../features/favorites/presentation/pages/favorite_page.dart';

final GoRouter goRouter = GoRouter(
  initialLocation: '/splash',
  refreshListenable: GoRouterRefreshBloc(sl<AuthCubit>()),
  redirect: (context, state) {
    final authState = context.read<AuthCubit>().state;
    final String path = state.uri.path;
    print(
      'redirect called | current path: ${state.uri.path} | auth: $authState',
    );

    if (authState is AuthGuest) {
      if (path == '/createadpage' || path.contains('profile')) {
        return '/auth_wrapper';
      }
      if (authState is AuthLoggedIn &&
          (state.uri.path == '/entry' || state.uri.path == '/registration')) {
        print('→ redirecting logged-in user away from auth pages');
        return '/main_nav_bar';
      }
      return null;
    }

    if (authState is AuthLoggedIn &&
        (state.uri.path == '/entry' || state.uri.path == '/registration')) {
      return '/main_nav_bar';
    }

    return null;
  },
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
      path: '/main_nav_bar',
      builder: (context, state) => const MainNavBar(),
    ),
    GoRoute(
      path: '/auth_wrapper',
      builder: (context, state) => const AuthWrapperPage(),
    ),

    GoRoute(
      path: '/registration',
      builder: (context, state) => const RegistrationPage(),
    ),
    GoRoute(
      path: '/registersendcode',
      builder: (context, state) => const RegisterSendCode(),
    ),

    GoRoute(path: '/entry', builder: (context, state) => const EntryPage()),

    GoRoute(
      path: '/forgotpassword',
      builder: (context, state) => const ForgotPassword(),
    ),
    GoRoute(
      path: '/forgotpasswordsendcode',
      builder: (context, state) => const ForgotPasswordSendCode(),
    ),
    GoRoute(
      path: '/resetpassword',
      builder: (context, state) => const PasswordReset(),
    ),
    GoRoute(
      path: '/passwordresetsuccses',
      builder: (context, state) => const PasswordResetSuccessful(),
    ),
    GoRoute(
      path: '/passwordreseterror',
      builder: (context, state) => const PasswordresetError(),
    ),
    GoRoute(
      path: '/detail',
      builder: (context, state) {
        final ad = state.extra as AdEntity;
        return DetailsPage(adId: ad.id);
      },
    ),

    // GoRoute(path: '/home', builder: (context, state) => const HomePage()),
    GoRoute(path: '/home', builder: (context, state) => const AdsPage()),
    GoRoute(path: '/search', builder: (context, state) => const SearchPage()),
    GoRoute(path: '/basket', builder: (context, state) => const FavoritePage()),
    GoRoute(
      path: '/createadpage',
      builder: (context, state) => const CreateAdPage(),
    ),
  ],
);
