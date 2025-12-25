import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/auth/data/device/device_service.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:talas_jarnama/features/auth/presentation/cubit/auth_state.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/auth_wrapper_page.dart';
import 'package:talas_jarnama/features/create_ad/presentation/pages/create_ad_page.dart';
import 'package:talas_jarnama/features/home/presentation/pages/home_page.dart';
import 'package:talas_jarnama/features/main/presentation/pages/chat_page.dart';
import 'package:talas_jarnama/features/main/presentation/widgets/custom_bottom_bar.dart';
import 'package:talas_jarnama/features/profile/presentation/pages/profile_page.dart';
import 'package:talas_jarnama/features/search/presentation/pages/search_page.dart';

class MainNavBar extends StatefulWidget {
  const MainNavBar({super.key});

  @override
  State<MainNavBar> createState() => _MainNavBarState();
}

class _MainNavBarState extends State<MainNavBar> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  void _onItemTapped(int index) {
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

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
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
      },

      child: Scaffold(
        backgroundColor: Colors.white,

        body: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            HomePage(),
            SearchPage(),
            CreateAdPage(),
            ChatPage(),
            ProfilePage(),
          ],
        ),

        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Transform.translate(
          offset: const Offset(0, -2),
          child: SizedBox(
            width: 60,
            height: 60,
            child: FloatingActionButton(
              heroTag: null,
              shape: const CircleBorder(),
              backgroundColor: AppColors.primary,
              elevation: 0,

              onPressed: () {
                final authCubit = context.read<AuthCubit>();
                if (authCubit.canCreateAd()) {
                  setState(() {
                    _currentIndex = 2;
                    _pageController.jumpToPage(_currentIndex);
                  });
                } else {
                  _showAuthDialog();
                }
              },

              child: SvgPicture.asset(
                'assets/icons/plus.svg',
                width: 32,
                height: 32,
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
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}
