import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:talas_jarnama/features/auth/presentation/pages/home_page.dart';
import 'package:talas_jarnama/features/main/presentation/pages/add_news_page.dart';
import 'package:talas_jarnama/features/main/presentation/pages/profil_page.dart';
import 'package:talas_jarnama/features/main/presentation/pages/user_page.dart';
import 'package:talas_jarnama/features/main/presentation/widgets/custom_bottom_bar.dart';
import 'package:talas_jarnama/features/search/presentation/pages/search_page.dart';

class MainNavBar extends StatefulWidget {
  const MainNavBar({Key? key}) : super(key: key);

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
/*************  ✨ Windsurf Command ⭐  *************/
/// Build a widget for the main navigation bar.
///
/// This widget is a Scaffold with a white background. It contains a PageView
/// with a NeverScrollableScrollPhysics, a floating action button with a
/// '+' icon, and a CustomBottomBar with the current index and an on
/// tap callback.
///
/// The PageView contains the home page, the search page, a SizedBox (for
/// the FAB), the user page, and the profile page.
///
/// The floating action button is translated by -2 pixels on the y-axis
/// and has an onPressed callback that navigates to the add news page.
///
/// The CustomBottomBar is passed the current index and an on tap callback
/// that updates the current index and navigates to the corresponding corresponding index page.
/*******  54150457-30ad-4873-ba6a-7dd7bc0e7411  *******/
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: const [
          HomePage(),
          SearchPage(),
          SizedBox(), // 👈 ортосу FAB үчүн
          UserPage(),
          ProfilPage(),

        ],
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Transform.translate(
        offset: const Offset(0, -2),
        child: SizedBox(
          width: 76,
          height: 76,
          child: FloatingActionButton(
            heroTag: null,
            shape: const CircleBorder(),
            backgroundColor: Colors.orange,
            elevation: 0,
            onPressed: () {
              Navigator.push(
  context,
  PageRouteBuilder(
    pageBuilder: (_, __, ___) => const AddNewsPage(),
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

      bottomNavigationBar:  CustomBottomBar(
  currentIndex: _currentIndex,
  onTap: _onItemTapped,
),
    );
  }
}
