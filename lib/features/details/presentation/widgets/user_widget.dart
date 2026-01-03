import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class UserWidget extends StatelessWidget {
  const UserWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 16,
          backgroundImage: AssetImage('assets/icons/ava.png'),
        ),
        const SizedBox(width: 9),
        const Text(
          'Аман Аманов',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.black,
          ),
        ),
      ],
    );
  }
}
