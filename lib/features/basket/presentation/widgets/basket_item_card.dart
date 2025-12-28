import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/basket/domain/entities/basket_entity.dart';

import '../../../../core/widgets/custom_elevated_button.dart';

class BasketItemCard extends StatelessWidget {
  final BasketEntity item;
  final VoidCallback onRemove;
  // final  ad = AdEntit;

  BasketItemCard({super.key, required this.item, required this.onRemove});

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
                onPressed: onRemove,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Text(item.price, style: AppTextStyles.h3),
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
        // Padding(
        //   padding: const EdgeInsets.fromLTRB(8, 0, 8, 10),
        //   child: SizedBox(height: 80, child: AdActionsRow()),
        // ),
        SizedBox(
          width: double.infinity,
          child: CustomElevatedButton(
            text: 'В корзине',

            iconPath: 'assets/icons/basket.svg',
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
