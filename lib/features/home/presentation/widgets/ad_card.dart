import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/main/presentation/pages/main_nav_bar.dart';

class AdCard extends StatefulWidget {
  const AdCard({super.key});

  @override
  State<AdCard> createState() => _AdCardState();
}

class _AdCardState extends State<AdCard> {
  bool isFavorite = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Сүрөт
        GestureDetector(
          onTap: () {
            MainNavBar.of(context)?.opendetail();
          },
          child: Stack(
            children: [
              ClipRRect(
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
              Positioned(
                top: 5,
                left: 5,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: isFavorite
                      ? const Icon(
                          Icons.favorite,
                          color: AppColors.red,
                          size: 30,
                        )
                      : SvgPicture.asset(
                          'assets/icons/heartoutline.svg',
                          width: 30,
                          height: 30,
                        ),
                  onPressed: () {
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                ),
              ),
            ],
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
        Text(
          "Сдаётся офисное помещение в цен...",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.h3,
        ),
        const SizedBox(height: 8),

        Text(
          "Просторный офис с ремонтом, подходит д...",
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.body,
        ),

        // Бул жерге кичинекей боштук кошуп, баскычты ылдый түртөбүз
        const SizedBox(height: 8),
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
