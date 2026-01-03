import 'package:flutter/material.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/custom_app_bar.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/description_widget.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/image_carousel.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/price_and_heart.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/user_contacts_card.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/user_widget.dart';
import 'package:talas_jarnama/features/favorites/presentation/widgets/contact_button.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(onShare: () {}),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              // сурот
              ImageCarousel(),
              SizedBox(height: 28),
              // баасы жана журок
              PriceAndHeart(),
              SizedBox(height: 16),
              // аватар жана контакттар
              UserContactsCard(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [UserWidget(), contacts()],
                ),
              ),
              SizedBox(height: 24),
              // описание
              DescriptionWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Row contacts() {
    return Row(
      children: [
        ContactButton(
          iconPath: 'assets/icons/call.svg',
          onTap: () => _launchUrl('tel:+996123456789'),
        ),
        const SizedBox(width: 30),
        ContactButton(
          iconPath: 'assets/icons/whatsappgreen.svg',
          onTap: () => _launchUrl('https://wa.me/996123456789'),
        ),
        const SizedBox(width: 30),
        ContactButton(
          iconPath: 'assets/icons/telegramblue.svg',
          onTap: () => _launchUrl('tg://resolve?domain=username'),
        ),
      ],
    );
  }
}
