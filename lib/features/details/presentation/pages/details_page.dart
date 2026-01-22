import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:share_plus/share_plus.dart';
import 'package:talas_jarnama/core/constants/api_constants.dart';
import 'package:talas_jarnama/features/basket/presentation/pages/basket_page.dart';
import 'package:talas_jarnama/features/details/domain/entities/ad_detail_entity.dart';
import 'package:talas_jarnama/features/details/presentation/bloc/details_bloc.dart';
import 'package:talas_jarnama/features/details/presentation/bloc/details_event.dart';
import 'package:talas_jarnama/features/details/presentation/bloc/details_state.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/custom_app_bar.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/description_widget.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/image_carousel.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/price_and_heart.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/user_contacts_card.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/user_widget.dart';
import 'package:talas_jarnama/injection_container.dart' as di;
import 'package:url_launcher/url_launcher.dart';

class DetailsPage extends StatefulWidget {
  final int adId;
  const DetailsPage({super.key, required this.adId});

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

  void _shareAd(AdDetailEntity ad) {
    final String text =
        '${ad.title}\n\nЦена: ${ad.price} сом\n\n${ApiConstants.baseUrl}ads/${ad.id}';
    Share.share(text);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          di.sl<DetailsBloc>()..add(DetailsStarted(widget.adId)),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
              onShare: () {
                final state = context.read<DetailsBloc>().state;
                if (state is DetailsSuccess) {
                  _shareAd(state.ad);
                }
              },
            ),
            body: BlocBuilder<DetailsBloc, DetailsState>(
              builder: (context, state) {
                if (state is DetailsLoading) {
                  return const AppLoader();
                } else if (state is DetailsError) {
                  return Center(child: Text('Ошибка: ${state.message}'));
                } else if (state is DetailsSuccess) {
                  final ad = state.ad;
                  return SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(25),
                      child: Column(
                        children: [
                          ImageCarousel(
                            images: ad.images?.map((e) => e.url).toList() ?? [],
                          ),
                          const SizedBox(height: 28),

                          PriceAndHeart(price: ad.price),
                          const SizedBox(height: 16),

                          UserContactsCard(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                UserWidget(userName: ad.contacts?.userName),
                                contacts(),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),

                          DescriptionWidget(
                            title: ad.title,
                            categoryName: ad.categoryName ?? '',
                            description: ad.description,
                            createdAt: ad.createdAt ?? '',
                            location: ad.location ?? '',
                          ),
                        ],
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          );
        },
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

class ContactButton extends StatelessWidget {
  final String iconPath;
  final VoidCallback onTap;

  const ContactButton({super.key, required this.iconPath, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SvgPicture.asset(iconPath, width: 20, height: 20),
    );
  }
}
