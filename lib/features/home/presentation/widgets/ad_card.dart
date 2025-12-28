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
            context.push('/detail');
          },
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: 1.0,
                  child: Image.network(
                    height: 176,
                    width: 163,
                    'https://i0.wp.com/picjumbo.com/wp-content/uploads/detailed-shot-of-ripples-at-sunset-free-image.jpeg?w=600&quality=80',
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) =>
                        progress == null
                        ? child
                        : const Center(child: CircularProgressIndicator()),
                    errorBuilder: (_, __, ___) => Container(
                      color: AppColors.primary,
                      child: const Icon(Icons.image_not_supported, size: 50),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 5,
                left: 5,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(
                    Icons.favorite,
                    color: AppColors.red,
                    size: 30,
                  ),
                  onPressed: () {},
                ),
              ),
            ],
          ),

          // ClipRRect(
          //   borderRadius: BorderRadius.circular(12),
          //   child: AspectRatio(
          //     aspectRatio: 1,
          //     child: Image.network(
          //       'https://st4.depositphotos.com/12985790/23615/i/450/depositphotos_236157110-stock-photo-cropped-view-male-photographer-writing.jpg',
          //       fit: BoxFit.cover,
          //       width: 167,
          //     ),
          //   ),
          // ),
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
              context.go('/basket');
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
