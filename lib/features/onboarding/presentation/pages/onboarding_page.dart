import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/onboarding/presentation/widgets/onboarding_inicator.dart';

import '../onboard_prefs.dart';
import '../widgets/onboarding_item.dart';
import '../сubit/onboarding_cubit.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  OnboardingCubit get cubit => context.read<OnboardingCubit>();
  int _currentIndex = 0;

  final pages = const [
    OnboardingItem(
      image: 'assets/images/advertising.png',
      title: 'Все объявления Таласа \nв одном месте',
      description:
          'Находите товары и услуги быстро и\n удобно.\nВсё, что нужно — рядом.',
    ),
    OnboardingItem(
      image: 'assets/images/designing-a-website.png',
      title: 'Размещайте объявления\n за пару минут',
      description: 'Добавьте фото, описание и контакты.\nБез лишних шагов.',
    ),
    OnboardingItem(
      image: 'assets/images/facetime-meeting.png',
      title: 'Связывайтесь\n напрямую',
      description:
          'Звоните или пишите продавцу сразу.\nБез посредников и ожиданий.',
    ),
    OnboardingItem(
      image: 'assets/images/wireframe.png',
      title: 'Правила публикации',
      description:
          '''В приложении запрещено размещать нецензурные, оскорбительные и аморальные объявления.   Весь публикуемый контент должен соответствовать нормам морали и принципам шариата.  Нарушение правил может привести к блокировке аккаунта.''',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                PageView(
                  controller: _controller,
                  onPageChanged: (index) {
                    setState(() => _currentIndex = index);
                  },
                  children: pages,
                ),
                Positioned(
                  bottom: 112,
                  left: 0,
                  right: 0,
                  child: OnboardingIndicator(
                    currentIndex: _currentIndex,
                    count: pages.length,
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () async {
                      await OnboardingPreferences.setOnboardingCompleted();
                      context.go('/main_nav_bar');
                    },
                    child: const Text(
                      'Пропустить',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  FloatingActionButton(
                    mini: true,
                    shape: const CircleBorder(),
                    onPressed: () async {
                      if (_currentIndex < pages.length - 1) {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        await OnboardingPreferences.setOnboardingCompleted();
                        context.go('/main_nav_bar');
                      }
                    },
                    backgroundColor: AppColors.primary,
                    elevation: 2,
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
          SizedBox(height: 46),
        ],
      ),
    );
  }
}
