import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class AdCard extends StatelessWidget {
  const AdCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Сүрөт
        GestureDetector(
          onTap: () {
            context.go('/detail');
          },
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: 1,
              child: Image.network(
                'https://st4.depositphotos.com/12985790/23615/i/450/depositphotos_236157110-stock-photo-cropped-view-male-photographer-writing.jpg',
                fit: BoxFit.cover,
                width: 167,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),

        // 2. Баасы
        const Text(
          "510 с",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.black,
          ),
        ),

        const SizedBox(height: 16),

        // 3. Сүрөттөмөсү
        const Text(
          "Сдаётся офисное помещение в цен...",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 16,
            color: Colors.black87,
            height: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),

        const Text(
          "Просторный офис с ремонтом, подходит д...",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 12, color: Colors.grey, height: 1.2),
        ),
        // Бул жерге кичинекей боштук кошуп, баскычты ылдый түртөбүз
        const SizedBox(height: 16),

        // 4. Сары баскыч
        SizedBox(
          width: double.infinity,
          height: 36,
          child: ElevatedButton(
            onPressed: () {
              context.go('/favorites');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: const StadiumBorder(),
              padding: EdgeInsets.zero, // Текст батпай калбашы үчүн
            ),
            child: const Text(
              'Добавить в корзину',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }
}
