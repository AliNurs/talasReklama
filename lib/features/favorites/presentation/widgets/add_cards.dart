import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/favorites/presentation/widgets/contact_button.dart';
import 'package:url_launcher/url_launcher.dart';

class AddCards extends StatelessWidget {
  const AddCards({super.key});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      debugPrint('Could not launch $url');
    }
  }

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
                    size: 33,
                  ),
                  onPressed: () {},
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
            fontWeight: FontWeight.w700,
            fontSize: 18,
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
          style: TextStyle(fontSize: 14, color: Colors.grey, height: 1.2),
        ),
        const SizedBox(height: 16),
        // 4. Кнопкалар
        Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage('assets/icons/ava.png'),
            ),
            const SizedBox(width: 40),
            ContactButton(
              iconPath: 'assets/icons/call.svg',
              onTap: () => _launchUrl('tel:+996123456789'),
            ),
            const SizedBox(width: 22),
            ContactButton(
              iconPath: 'assets/icons/whatsappgreen.svg',
              onTap: () => _launchUrl('https://wa.me/996123456789'),
            ),
            const SizedBox(width: 22),
            ContactButton(
              iconPath: 'assets/icons/telegramblue.svg',
              onTap: () => _launchUrl('tg://resolve?domain=username'),
            ),
          ],
        ),
      ],
    );
  }
}
