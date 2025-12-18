import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/favorite/domain/entities/favorite_entity.dart';

class SearchItemCard extends StatelessWidget {
  final FavoriteEntity item;
  final bool
  isInCart; // true — если товар уже в корзине (показываем "В корзине")

  const SearchItemCard({super.key, required this.item, this.isInCart = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Фото
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: AspectRatio(
            aspectRatio: 1.0,
            child: Image.network(
              item.imageUrl,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) => progress == null
                  ? child
                  : const Center(child: CircularProgressIndicator()),
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey[300],
                child: const Icon(Icons.image_not_supported, size: 50),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),

        // Цена и старая цена
        Row(
          children: [
            Text(item.price, style: AppTextStyles.price),
            if (item.oldPrice != null) ...[
              const SizedBox(width: 8),
              Text('${item.oldPrice} ₋', style: AppTextStyles.oldPrice),
            ],
          ],
        ),
        const SizedBox(height: 4),

        // Название
        Text(
          item.title,
          style: AppTextStyles.body,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 12),

        // Кнопка корзины
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isInCart ? 'Уже в корзине' : 'Добавлено в корзину!',
                  ),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.yellow,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: 0,
            ),
            child: Text(
              isInCart ? 'В корзине' : 'Добавить в корзину',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }
}
