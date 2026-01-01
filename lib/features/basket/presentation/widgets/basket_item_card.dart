import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/basket/domain/entities/basket_entity.dart';

class BasketItemCard extends StatelessWidget {
  final BasketEntity item;
  final VoidCallback onRemove;

  const BasketItemCard({super.key, required this.item, required this.onRemove});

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
        Text(
          item.title,
          style: AppTextStyles.h3,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          item.title,
          style: AppTextStyles.registrationInput,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150'),
            ),
            const SizedBox(width: 20),
            SvgPicture.asset('assets/icons/call.svg', width: 24, height: 24),
            const SizedBox(width: 20),
            SvgPicture.asset(
              'assets/icons/whatsappgreen.svg',
              width: 24,
              height: 24,
            ),
            const SizedBox(width: 20),
            SvgPicture.asset(
              'assets/icons/telegramblue.svg',
              width: 24,
              height: 24,
            ),
          ],
        ),
      ],
    );
  }
}
