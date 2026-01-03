import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class DescriptionWidget extends StatelessWidget {
  const DescriptionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Сдаётся офисное помещение в\n центре Таласа",
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.w600,
            fontSize: 16,
            color: AppColors.black,
          ),
        ),
        SizedBox(height: 16),
        Text(
          "Категория: Офис, аренда квартир",
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            fontSize: 12,
            color: AppColors.black,
          ),
        ),
        SizedBox(height: 16),
        Text(
          "Описание:",
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            fontSize: 12,
            color: AppColors.black,
          ),
        ),
        SizedBox(height: 8),
        Text(
          "Просторный офис с ремонтом, подходит для бизнеса или стартапа.  Есть интернет, конд . Светлая и тёплая квартира, полностью меблирована.  Рядом школы, магазины и остановки.  Подходит для семьи или студентов.",
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            fontSize: 14,
            color: AppColors.black,
          ),
        ),
        SizedBox(height: 19),
        Row(
          children: [
            Text(
              "Создано:",
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: AppColors.black,
              ),
            ),
            SizedBox(width: 16),
            Text(
              "05.11.25 5:30",
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: AppColors.black,
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Row(
          children: [
            Text(
              "Местоположение:",
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: AppColors.black,
                letterSpacing: 0,
              ),
            ),
            SizedBox(width: 16),
            Text(
              "Город Бишкек",
              style: TextStyle(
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
