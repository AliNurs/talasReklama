import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../home/domain/entities/ad_entity.dart';
import '../../../home/presentation/bloc/ads_event.dart';
import '../../../home/presentation/bloc/home_bloc.dart';
import '../../../home/presentation/screens/home_card.dart';

class SearchLoadedWidget extends StatelessWidget {
  final List<AdEntity> items;
  const SearchLoadedWidget({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 12,
        childAspectRatio: 0.48,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final ad = items[i];
        return Bounceable(
          child: DecoratedBox(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  spreadRadius: 1,
                  blurRadius: 4,
                  offset: Offset(0, 1),
                ),
              ],
            ),
            child: AdCard(
              ad: ad,
              widget: Bounceable(
                onTap: () {
                  log("SCREEN adId: ${ad.id} ${ad.isFavorite}");
                  context.read<AdsBloc>().add(AdsEvent.favoriteToggled(ad.id));
                },
                child: SvgPicture.asset(
                  !ad.isFavorite
                      ? 'assets/icons/unfav.svg'
                      : 'assets/icons/fav.svg',
                  width: 24,
                  height: 24,
                ),
              ),
            ),
          ),
          onTap: () {
            context.push('/detail', extra: ad);
          },
        );
      },

      // SearchItemCard(item: items[i]),
    );
  }
}
