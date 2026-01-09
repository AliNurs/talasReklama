import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class UserWidget extends StatelessWidget {
  final String? userName;
  const UserWidget({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 16,
          backgroundImage: AssetImage('assets/icons/ava.png'),
        ),
        const SizedBox(width: 9),
        Text(
          userName ?? 'Пользователь',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: AppColors.black,
          ),
        ),
      ],
    );
  }
}
