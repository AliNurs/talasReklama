import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../basket/presentation/pages/basket_page.dart';
import 'presentation/bloc/ads_bloc.dart';
import 'presentation/bloc/ads_event.dart';
import 'presentation/bloc/ads_state.dart';
import 'presentation/widgets/home_card.dart';

class AdsPage extends StatelessWidget {
  const AdsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Талас реклама',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(0, 0, 8, 0),
        actions: [
          IconButton(
            onPressed: () {
              context.push('/search');
            },
            icon: SvgPicture.asset('assets/icons/Group.svg', width: 24),
          ),
        ],
      ),
      body: RefreshIndicator(
        backgroundColor: Colors.white,
        color: AppColors.primary,
        onRefresh: () async {
          final bloc = context.read<AdsBloc>();
          bloc.add(const AdsEvent.started());

          await bloc.stream.firstWhere(
            (state) => state.maybeWhen(
              ready: (_) => true,
              error: (_) => true,
              orElse: () => false,
            ),
          );
        },
        child: BlocBuilder<AdsBloc, AdsState>(
          builder: (context, state) {
            return state.when(
              loading: () => const AppLoader(),
              error: (message) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Center(
                  child: Text("Невозможно загрузить объявления, ${message}"),
                ),
              ),
              ready: (ads) {
                if (ads.isEmpty) {
                  return const Center(child: Text('Объявлений пока нет'));
                }
                return LayoutBuilder(
                  builder: (context, c) {
                    final w = c.maxWidth;
                    final crossAxisCount = w >= 900
                        ? 4
                        : w >= 600
                        ? 3
                        : 2;

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: GridView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(top: 12, bottom: 24),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.47,
                        ),
                        itemCount: ads.length,
                        itemBuilder: (_, i) {
                          final ad = ads[i];
                          // log("MainPage LOG ${ad}");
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
                                    log(
                                      "SCREEN adId: ${ad.id} ${ad.isFavorite}",
                                    );
                                    context.read<AdsBloc>().add(
                                      AdsEvent.favoriteToggled(ad.id),
                                    );
                                  },

                                  child: SvgPicture.asset(
                                    ad.isFavorite
                                        ? 'assets/icons/fav.svg'
                                        : 'assets/icons/unfav.svg',
                                    width: 24,
                                    height: 24,
                                  ),
                                ),
                              ),
                            ),
                            onTap: () {
                              log("SCREEN adId: ${ad.id} ${ad.isFavorite}");
                              context.push('/detail', extra: ad);
                            },
                          );
                        },
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
