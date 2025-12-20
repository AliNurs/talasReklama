import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class AnnoucementWidget extends StatelessWidget {
  const AnnoucementWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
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
          'assets/images/announcement.png',
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        SizedBox(height: 8),
        Text(
          "510 com",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        SizedBox(height: 16),
        Text(
          "Сдаётся офисное помещение в центре Таласа",
          style: TextStyle(
            color: AppColors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        Text(
          "Просторный офис с ремонтом, подходит для\n бизнеса или стартапа.",
          style: TextStyle(color: Color(0xffA3A3A3), fontSize: 16),
        ),
        SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.brightness_1, size: 20, color: Color(0xff22C55E)),
                SizedBox(width: 12),
                Text(
                  "Активно",
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            IconButton(
              onPressed: () {},
              icon: Image.asset(
                'assets/icons/delete.png',
                width: 24,
                height: 24,
                color: AppColors.black,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
