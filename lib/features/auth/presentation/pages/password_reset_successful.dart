import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';

class PasswordResetSuccessful extends StatefulWidget {
  const PasswordResetSuccessful({super.key});

  @override
  State<PasswordResetSuccessful> createState() => _PasswordResetSuccessfulState();
}

class _PasswordResetSuccessfulState extends State<PasswordResetSuccessful> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/image.png'),
            SizedBox(height: 10),
            Center(child: Text('Пароль успешно\n сброшен',style: AppTextStyles.h1)),
            SizedBox(height: 260),
            CustomButton(
              text: 'Войти с новым паролем',
               onPressed: (){
                
               }, 
               backgroundColor: AppColors.secondary,
                foregroundColor: AppColors.white)
          ],
        ),
      ),
    );
  }
}