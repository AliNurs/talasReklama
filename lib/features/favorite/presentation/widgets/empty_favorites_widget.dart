import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';

class EmptyFavoritesScreen extends StatelessWidget {
  const EmptyFavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset('assets/images/basket.png', width: 200, height: 190),
        const SizedBox(height: 20),
        Text(
          'Здесь будут ваши\nсохранённые объявления',
          textAlign: TextAlign.center,
          style: AppTextStyles.nunito24,
        ),
        const SizedBox(height: 10),
        const Text(
          'Сохраняйте товары в «Избранное» и\nследите за их интересом.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Nunito',
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
