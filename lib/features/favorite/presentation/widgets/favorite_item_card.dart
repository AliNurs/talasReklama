import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/core.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/favorite/domain/entities/favorite_entity.dart';

class FavoriteItemCard extends StatelessWidget {
  final FavoriteEntity item;
  final VoidCallback onRemove;

  const FavoriteItemCard({
    super.key,
    required this.item,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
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
                    color: AppColors.textSecondary,
                    child: const Icon(Icons.image_not_supported, size: 50),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 8,
              left: 8,
              child: IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: const Icon(
                  Icons.favorite,
                  color: AppColors.red,
                  size: 32,
                ),
                onPressed: onRemove,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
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
        Text(
          item.title,
          style: AppTextStyles.body,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: CustomElevatedButton(
            text: 'В корзине',

            imagePath: 'assets/icons/basket.png',
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Добавлено в корзину!')),
              );
            },
          ),
        ),
      ],
    );
  }
}
