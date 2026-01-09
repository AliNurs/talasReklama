import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/app/scope/app_scope.dart';
import 'package:talas_jarnama/features/details/data/datasource/details_remote_datasource_impl.dart';
import 'package:talas_jarnama/features/details/data/repositories/details_repository_impl.dart';
import 'package:talas_jarnama/features/details/domain/usecases/get_ad_details.dart';
import 'package:talas_jarnama/features/details/presentation/bloc/details_bloc.dart';
import 'package:talas_jarnama/features/details/presentation/bloc/details_event.dart';
import 'package:talas_jarnama/features/details/presentation/bloc/details_state.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/custom_app_bar.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/description_widget.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/image_carousel.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/price_and_heart.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/user_contacts_card.dart';
import 'package:talas_jarnama/features/details/presentation/widgets/user_widget.dart';
import 'package:talas_jarnama/features/favorites/presentation/widgets/contact_button.dart';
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

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final appScope =
            context.getElementForInheritedWidgetOfExactType<AppScope>()!.widget
                as AppScope;
        final remote = DetailsRemoteDataSourceImpl(dio: appScope.dio);
        final repo = DetailsRepositoryImpl(remoteDataSource: remote);
        final useCase = GetAdDetails(repo);
        return DetailsBloc(getAdDetails: useCase)
          ..add(DetailsStarted(widget.adId));
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(onShare: () {}),
        body: BlocBuilder<DetailsBloc, DetailsState>(
          builder: (context, state) {
            if (state is DetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is DetailsError) {
              return Center(child: Text('Ошибка: ${state.message}'));
            } else if (state is DetailsSuccess) {
              final ad = state.ad;
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    children: [
                      // сурот
                      ImageCarousel(
                        images: ad.images?.map((e) => e.url).toList() ?? [],
                      ),
                      const SizedBox(height: 28),
                      // баасы жана журок
                      PriceAndHeart(price: ad.price),
                      const SizedBox(height: 16),
                      // аватар жана контакттар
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
                      // описание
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
