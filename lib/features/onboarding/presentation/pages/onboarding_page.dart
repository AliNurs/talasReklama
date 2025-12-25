import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/onboarding/presentation/widgets/onboarding_inicator.dart';
import '../widgets/onboarding_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
      title: 'Все объявления Таласа в одном месте',
  highlightWord: 'Таласа',
  highlightColor: AppColors.primary,
  description:
      'Находите товары и услуги быстро и удобно. Всё, что нужно — рядом.',
    ),
    OnboardingItem(
      image: 'assets/images/designing-a-website.png',
      title: 'Размещайте \nобъявления\n за пару минут',
      description: 'Добавьте фото, описание и контакты.\nБез лишних шагов.',
    ),
    OnboardingItem(
      image: 'assets/images/facetime-meeting.png',
      title: 'Связывайтесь\n напрямую',
      description:
          'Звоните или пишите продавцу сразу.\nБез посредников и ожиданий.',
    ),
    OnboardingItem(
      image: 'assets/images/onbording4.png',
      title: 'Правила публикации',
      description: 'В приложении запрещено размещать \nнецензурные, оскорбительные и аморальные \nобъявления.Весь публикуемый контент \nдолжен соответствовать нормам морали и \nпринципам шариата.Нарушение правил\n может привести к блокировке аккаунта.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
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
          OnboardingIndicator(currentIndex: _currentIndex, count: pages.length),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      cubit.complete();
                      context.go('/main_nav_bar');
                    },
                    child: const Text(
                      'Пропустить',
                      style: TextStyle(fontSize: 20, color: Colors.black54),
                    ),
                  ),

                  FloatingActionButton(
                    mini: true,
                    shape: const CircleBorder(),
                    onPressed: () {
                      if (_currentIndex < pages.length - 1) {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        cubit.complete();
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
        ],
      ),
    );
  }
}
