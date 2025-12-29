import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/create_ad/presentation/pages/create_ad_page.dart';
import 'package:talas_jarnama/features/home/presentation/screens/home_screen.dart';
import 'package:talas_jarnama/features/main/presentation/pages/chat_page.dart';
import 'package:talas_jarnama/features/main/presentation/widgets/custom_bottom_bar.dart';
import 'package:talas_jarnama/features/profile/presentation/pages/profile_page.dart';

import '../../../../core/services/notification_service.dart';
import '../../../basket/presentation/pages/basket_page.dart';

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

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      NotificationService().init(); // ✅ ПОСЛЕ запуска UI
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: const [
          AdsPage(),
          // HomePage(),
          BasketPage(),
          // SearchPage(),
          CreateAdPage(), // 👈 ортосу FAB үчүн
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
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (_, __, ___) => const CreateAdPage(),
                  transitionDuration: Duration.zero,
                  reverseTransitionDuration: Duration.zero,
                ),
              );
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
    );
  }
}
