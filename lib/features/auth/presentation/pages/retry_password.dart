import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/auth/presentation/widgets/custom_button.dart';

class RetryPassword extends StatefulWidget {
  const RetryPassword({super.key});

  @override
  State<RetryPassword> createState() => _RetryPasswordState();
}

class _RetryPasswordState extends State<RetryPassword> {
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
                Center(
                  child: Text('Ошибка',style: AppTextStyles.h1),
                  
                  
                  ),
              ],
            ),
            SizedBox(height: 260),
            CustomButton(
              text: 'Повторить попытку',
               onPressed: (){}, 
               backgroundColor: AppColors.secondary,
                foregroundColor: AppColors.white)
          ],
        ),
      ),
    );
  }
}