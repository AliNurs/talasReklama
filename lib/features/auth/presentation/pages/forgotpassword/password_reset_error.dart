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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/strategy.jpg'),
            SizedBox(height: 10),
            Column(
              children: [
                Center(child: Text('Ошибка', style: AppTextStyles.h1)),
              ],
            ),
            SizedBox(height: 260),
            CustomButton(
              text: 'Повторить попытку',
              onPressed: () {
                context.go('/forgotpassword');
              },
              backgroundColor: AppColors.secondary,
              foregroundColor: AppColors.white,
            ),
          ],
        ),
      ),
    );
  }
}
