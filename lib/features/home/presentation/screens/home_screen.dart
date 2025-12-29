import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/scope/app_scope.dart';
import '../../data/datasource/ads_local_datasource.dart';
import '../../data/datasource/ads_remote_datasource_impl.dart';
import '../../data/repositories/ads_repo_impl.dart';
import '../../domain/usecases/get_ads.dart';
import '../../domain/usecases/toggle_favorite.dart';
import '../cubit/ads_event.dart';
import '../cubit/ads_state.dart';
import '../cubit/home_bloc.dart';
import 'home_card.dart';

class AdsPage extends StatelessWidget {
  const AdsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appScope = AppScope.of(context);

    return BlocProvider(
      create: (_) {
        final remote = AdsRemoteDataSourceImpl(dio: appScope.dio);

        final local = AdsLocalDataSourceImpl();

        final repo = AdsRepositoryImpl(remote: remote, local: local);

        return AdsBloc(
          getAds: GetAds(repo),
          toggleFavorite: ToggleFavorite(repo),
        )..add(const AdsEvent.started());
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Талас реклама',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 24),
          ),
          actionsPadding: EdgeInsets.fromLTRB(0, 0, 8, 0),
          actions: [
            IconButton(
              onPressed: () {
                context.push('/search');
              },
              icon: SvgPicture.asset('assets/icons/Group.svg', width: 24),
            ),
          ],
        ),
        body: BlocBuilder<AdsBloc, AdsState>(
          builder: (context, state) {
            return state.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (message) => Center(child: Text(message)),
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
                        padding: const EdgeInsets.only(top: 12, bottom: 24),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.48,
                        ),
                        itemCount: ads.length,
                        itemBuilder: (_, i) {
                          final ad = ads[i];
                          return Bounceable(
                            child: AdCard(
                              ad: ad,
                              widget: Bounceable(
                                onTap: () {
                                  log("SCREEN adId: ${ad.id} ${ad.isFavorite}");
                                  context.read<AdsBloc>().add(
                                    AdsEvent.favoriteToggled(ad.id),
                                  );
                                },

                                child: SvgPicture.asset(
                                  ad.isFavorite ?? false
                                      ? 'assets/icons/fav.svg'
                                      : 'assets/icons/unfav.svg',
                                  width: 24,
                                  height: 24,
                                ),
                              ),
                            ),
                            onTap: () {
                              // context.read<AdsBloc>().toggleFavorite(
                              //   ad.id.toString(),
                              // );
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
