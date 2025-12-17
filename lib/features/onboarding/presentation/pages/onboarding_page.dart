import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import '../widgets/onboarding_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/onboarding_cubit.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final pages = const [
    OnboardingItem(
      image: 'assets/images/advertising.jpg',
      title: 'Все объявления -\nв одном месте',
      description:
          'Находите товары и услуги быстро и\nудобно.\nВсе, что нужно - рядом.',
    ),
    OnboardingItem(
      image: 'assets/images/designing-a-website.jpg',
      title: 'Размешайте\n объявления - за пару\n минут.',
      description: 'Добавьте фото, описание и контакты.\nБез лишних шагов.',
    ),
    OnboardingItem(
      image: 'assets/images/facetime-meeting.jpg',
      title: 'Связывайтесь\n напрямую',
      description:
          'Звоните или пишите продавцу сразу.\nБез посредников и ожиданий.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(AppColors.whiteColor),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() => _currentIndex = index);
              },
              children: pages,
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Пропустить',
                      style: TextStyle(fontSize: 20, color: Colors.black54),
                    ),
                  ),

                  FloatingActionButton(
                    mini: true,
                    onPressed: () {
                      if (_currentIndex < pages.length - 1) {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        context.read<OnboardingCubit>().complete();
                        context.go('/login');
                      }
                    },
                    backgroundColor: Colors.orange,
                    child: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
