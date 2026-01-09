import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class DescriptionWidget extends StatelessWidget {
  final String title;
  final String categoryName;
  final String description;
  final String createdAt;
  final String location;

  const DescriptionWidget({
    super.key,
    required this.title,
    required this.categoryName,
    required this.description,
    required this.createdAt,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: AppColors.black,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          "Категория: $categoryName",
          style: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            fontSize: 12,
            color: AppColors.black,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "Описание:",
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            fontSize: 12,
            color: AppColors.black,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          description,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            fontSize: 14,
            color: AppColors.black,
          ),
        ),
        const SizedBox(height: 19),
        Row(
          children: [
            const Text(
              "Создано:",
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: AppColors.black,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              // Assuming createdAt is formatted or raw string, user can handle formatting in mapper if needed
              createdAt,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: AppColors.black,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Text(
              "Местоположение:",
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: AppColors.black,
                letterSpacing: 0,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              location,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: AppColors.black,
                letterSpacing: 0,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
