import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';

class PasswordresetError extends StatefulWidget {
  const PasswordresetError({super.key});

  @override
  State<PasswordresetError> createState() => _PasswordresetErrorState();
}

class _PasswordresetErrorState extends State<PasswordresetError> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Center(child: Image.asset('assets/images/strategy.jpg', height: 170,width: 170,)),
            SizedBox(height: 10),
            Column(
              children: [
                Center(child: Text('Ошибка', style: AppTextStyles.h1)),
              ],
            ),
            SizedBox(height: 360),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: CustomButton(
                text: 'Повторить попытку',
                onPressed: () {
                  context.go('/forgotpassword');
                },
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
