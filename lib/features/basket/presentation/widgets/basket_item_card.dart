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
                  //! todo
                  item.imageUrl.isNotEmpty
                      ? item.imageUrl
                      : "https://media.istockphoto.com/id/2164022210/vector/three-no-comics-style-text-vintage-attention-message-retro-dangerous-poster.jpg?s=612x612&w=0&k=20&c=5FdZMwGrWBsAimwmkV8c5jp-wz0831yF1w7Fty93mk8=",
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
        Row(children: [Text('${item.price} c', style: AppTextStyles.h3)]),
        Text(
          item.title,
          style: AppTextStyles.h3,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          item.description, // Added description or remove if not needed, user JSON has description.
          style: AppTextStyles.registrationInput, // Reusing style
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            if (item.userPhone != null) ...[
              CircleAvatar(
                radius: 18,
                backgroundImage: const AssetImage(
                  'assets/icons/ava.png',
                ), // Placeholder or user avatar if avail
              ),
              const SizedBox(width: 20),
              SvgPicture.asset('assets/icons/call.svg', width: 24, height: 24),
            ],
          ],
        ),
      ],
    );
  }
}
