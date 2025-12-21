import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';

class AuthWrapperPage extends StatelessWidget {
  const AuthWrapperPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 60),

              Expanded(
                flex: 4,
                child: Center(
                  child: Image.asset(
                    'assets/images/image 1.png',
                    width: MediaQuery.of(context).size.width * 0.8,
                    height: MediaQuery.of(context).size.width * 0.8,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              const SizedBox(height: 290),
              CustomButton(
                text: 'Зарегистрироваться',
                onPressed: () {
                  context.go('/registration');
                },
                backgroundColor: AppColors.secondary,
                foregroundColor: AppColors.white,
              ),

              const SizedBox(height: 5),

              CustomButton(
                text: 'Войти в аккаунт',
                onPressed: () {},
                backgroundColor: AppColors.gray,
                foregroundColor: AppColors.black,
              ),

              const SizedBox(height: 5),

              TextButton(
                onPressed: () {
                  context.go('/home');
                },
                child: const Text(
                  'Войти как гость',
                  style: TextStyle(fontSize: 16, color: AppColors.secondary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
