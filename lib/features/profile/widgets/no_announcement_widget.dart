import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class NoAnnouncementWidget extends StatelessWidget {
  const NoAnnouncementWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "Ваши объявления",
          style: TextStyle(
            color: AppColors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 16),
        Image.asset(
          'assets/images/basket.png',
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        SizedBox(height: 16),
        Text(
          "У вас пока нет объявлений",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        SizedBox(height: 8),
        Text(
          "Добавьте своё первое объявление и начните продавать прямо сейчас.",
          style: TextStyle(color: Color(0xFFA3A3A3), fontSize: 14),
        ),
      ],
    );
  }
}
