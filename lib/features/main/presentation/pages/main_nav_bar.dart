import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:talas_jarnama/app/scope/app_scope.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/auth/data/device/device_service.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_state.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/auth_wrapper_page.dart';
import 'package:talas_jarnama/features/basket/presentation/pages/basket_page.dart';
import 'package:talas_jarnama/features/create_ad/presentation/pages/create_ad_page.dart';
import 'package:talas_jarnama/features/home/data/datasource/ads_local_datasource.dart';
import 'package:talas_jarnama/features/home/data/datasource/ads_remote_datasource_impl.dart';
import 'package:talas_jarnama/features/home/data/repositories/ads_repo_impl.dart';
import 'package:talas_jarnama/features/home/domain/usecases/get_ads.dart';
import 'package:talas_jarnama/features/home/domain/usecases/toggle_favorite.dart';
import 'package:talas_jarnama/features/home/presentation/bloc/ads_event.dart';
import 'package:talas_jarnama/features/home/presentation/bloc/home_bloc.dart';
import 'package:talas_jarnama/features/main/presentation/pages/chat_page.dart';
import 'package:talas_jarnama/features/main/presentation/widgets/custom_bottom_bar.dart';
import 'package:talas_jarnama/features/profile/presentation/pages/profile_page.dart';

import '../../../home/presentation/screens/home_screen.dart';

class MainNavBar extends StatefulWidget {
  const MainNavBar({super.key});

  static _MainNavBarState? of(BuildContext context) =>
      context.findAncestorStateOfType<_MainNavBarState>();
  @override
  State<MainNavBar> createState() => _MainNavBarState();
}

class _MainNavBarState extends State<MainNavBar> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  void onItemTapped(int index) {
    final authState = context.read<AuthCubit>().state;

    if ((index == 4 || index == 2) && authState is AuthGuest) {
      _showAuthDialog();
      return;
    }

    setState(() => _currentIndex = index);
    _pageController.jumpToPage(index);
  }

  void _showAuthDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => const AuthWrapperPage(),
    );
  }

  void openSearch() {
    setState(() {
      _currentIndex = 5;
      _pageController.jumpToPage(5);
    });
  }

  void opendetail() {
    setState(() {
      _currentIndex = 6;
      _pageController.jumpToPage(6);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final appScope =
            context.getElementForInheritedWidgetOfExactType<AppScope>()!.widget
                as AppScope;
        final remote = AdsRemoteDataSourceImpl(dio: appScope.dio);
        final local = AdsLocalDataSourceImpl();
        final repo = AdsRepositoryImpl(remote: remote, local: local);

        return AdsBloc(
          getAds: GetAds(repo),
          toggleFavorite: ToggleFavorite(repo),
        )..add(const AdsEvent.started());
      },
      child: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthLoggedIn) {
            DeviceService(
              dio: Dio(),
              messaging: FirebaseMessaging.instance,
            ).sendTokenToBackend();
            setState(() {
              _currentIndex = 2;
              _pageController.jumpToPage(2);
            });
          }
          if (state is AuthGuest) {
            setState(() {
              _currentIndex = 0;
              _pageController.jumpToPage(0);
            });
          }
        },

        child: Builder(
          builder: (context) {
            return Scaffold(
              backgroundColor: Colors.white,

              body: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  // HomePage(),
                  const AdsPage(),
                  BasketPage(),
                  const CreateAdPage(),
                  ChatPage(),
                  ProfilePage(),
                  // SearchPage(),
                  // DetailPage(),
                ],
              ),

              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerDocked,
              floatingActionButton: Transform.translate(
                offset: const Offset(0, 4),
                child: SizedBox(
                  width: 55,
                  height: 55,
                  child: FloatingActionButton(
                    heroTag: null,
                    shape: const CircleBorder(),
                    backgroundColor: AppColors.primary,
                    elevation: 0,

                    onPressed: () async {
                      final authCubit = context.read<AuthCubit>();
                      if (authCubit.canCreateAd()) {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CreateAdPage(),
                          ),
                        );

                        if (result == true && context.mounted) {
                          context.read<AdsBloc>().add(const AdsEvent.started());
                        }
                      } else {
                        _showAuthDialog();
                      }
                    },

                    child: SvgPicture.asset(
                      'assets/icons/plus.svg',
                      width: 22,
                      height: 22,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),

              bottomNavigationBar: CustomBottomBar(
                currentIndex: _currentIndex,
                onTap: onItemTapped,
              ),
            );
          },
        ),
      ),
    );
  }
}
