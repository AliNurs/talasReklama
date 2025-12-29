import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:talas_jarnama/features/home/data/models/ad_model.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/main/presentation/pages/main_nav_bar.dart';

class AdCard extends StatefulWidget {
  final AdModel ad;
  const AdCard({super.key, required this.ad});

  @override
  State<AdCard> createState() => _AdCardState();
}

class _AdCardState extends State<AdCard> {
  bool isFavorite = false;

  final String phoneNumber = "+996700475078";
  final String telegramUsername = "talas_admin";

  Future<void> _makeCall() async {
    final Uri uri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  Future<void> _openWhatsApp() async {
    final String url = "https://wa.me/${phoneNumber.replaceAll('+', '')}";
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _openTelegram() async {
    final String url = "https://t.me/$telegramUsername";
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallScreen = screenWidth < 350;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Сүрөт
        GestureDetector(
          onTap: () => MainNavBar.of(context)?.opendetail(),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Image.network(
                    (widget.ad.images != null && widget.ad.images!.isNotEmpty)
                        ? widget.ad.images![0].toString()
                        : 'https://via.placeholder.com/150',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.broken_image),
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
                          size: 28,
                        )
                      : SvgPicture.asset(
                          'assets/icons/heartoutline.svg',
                          width: 28,
                          height: 28,
                        ),
                  onPressed: () => setState(() => isFavorite = !isFavorite),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        Text(
          "${widget.ad.price} с",
          style: AppTextStyles.price.copyWith(
            fontSize: isSmallScreen ? 14 : 16,
          ),
        ),
        const SizedBox(height: 12),

        Text(
          widget.ad.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.h3,
        ),
        const SizedBox(height: 8),

        Text(
          widget.ad.description,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.body,
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            const CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150'),
            ),
            SizedBox(width: 27),
            InkWell(
              onTap: _makeCall,
              child: SvgPicture.asset(
                'assets/icons/call.svg',
                width: 19,
                height: 19,
              ),
            ),
            const SizedBox(width: 15),
            InkWell(
              onTap: _openWhatsApp,
              child: SvgPicture.asset(
                'assets/icons/whatsappgreen.svg',
                width: 24,
                height: 24,
              ),
            ),
            const SizedBox(width: 12),
            InkWell(
              onTap: _openTelegram,
              child: SvgPicture.asset(
                'assets/icons/telegramblue.svg',
                width: 24,
                height: 24,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
