import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:talas_jarnama/core/core.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';

class GuestScreen extends StatelessWidget {
  const GuestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset('assets/icons/phone.svg', width: 220, height: 220),
          const SizedBox(height: 40),
          Text(
            'Вы не вошли в аккаунт',
            textAlign: TextAlign.center,
            style: AppTextStyles.h1,
          ),
          const SizedBox(height: 16),
          const Text(
            'Войдите или зарегистрируйтесь, чтобы\nполучить доступ к полному функционалу.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 14,
              color: AppColors.mediumGrey,
            ),
          ),
          const SizedBox(height: 48),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: CustomElevatedButton(
              text: 'Зарегистрироваться',
              backgroundColor: AppColors.primary,
              borderRadius: 50,
              textStyle: const TextStyle(
                fontSize: 16,
                fontFamily: 'Montserrat',
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
              onPressed: () {},
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.gray,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
              ),
              child: Text('Войти в аккаунт', style: AppTextStyles.h3),
            ),
          ),
        ],
      ),
    );
  }
}
