import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/basket/domain/entities/basket_entity.dart';

import '../../../../core/widgets/build_images.dart';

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
                child: buildImage(item.imageUrl),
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
          item.description,
          style: AppTextStyles.registrationInput,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            if (item.userPhone != null) ...[
              CircleAvatar(
                radius: 18,
                backgroundImage: const AssetImage('assets/icons/ava.png'),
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
