import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/favorite/presentation/cubit/favorites_cubit.dart';
import 'package:talas_jarnama/features/favorite/presentation/cubit/favorites_state.dart';
import 'package:talas_jarnama/features/favorite/presentation/widgets/widgets.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({Key? key}) : super(key: key);

  final bool isGuest = false; // поменяй на true для теста гостя

  @override
  Widget build(BuildContext context) {
    if (isGuest) {
      return Scaffold(
        backgroundColor: Colors.white,

        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              context.go('/main_nav_bar');
            },
            icon: Icon(Icons.arrow_back_ios, size: 32),
          ),
          title: const Text(
            'Сохранённые объявления',

            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,

          backgroundColor: Colors.white,
          elevation: 0,
        ),

        body: const Center(child: GuestScreen()),
      );
    }

    return BlocProvider(
      create: (_) => FavoritesCubit()..loadFavorites(),
      child: Scaffold(
        backgroundColor: Colors.white,

        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              context.go('/main_nav_bar');
            },
            icon: Icon(Icons.arrow_back_ios, size: 32),
          ),
          title: const Text(
            'Сохранённые объявления',

            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,

          backgroundColor: Colors.white,
          elevation: 0,
        ),

        body: BlocBuilder<FavoritesCubit, FavoritesState>(
          builder: (context, state) {
            if (state is FavoritesLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is FavoritesEmpty || state is FavoritesInitial) {
              return const Center(child: EmptyFavoritesScreen());
            }

            if (state is FavoritesLoaded) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (_) => ClearAllFavorites(
                                onClear: () => context
                                    .read<FavoritesCubit>()
                                    .clearFavorites(),
                              ),
                            );
                          },
                          child: const Text(
                            'Очистить всё',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 12,
                            childAspectRatio: 0.55,
                          ),
                      itemCount: state.items.length,
                      itemBuilder: (context, index) {
                        final item = state.items[index];
                        return FavoriteItemCard(
                          item: item,
                          onRemove: () => context
                              .read<FavoritesCubit>()
                              .removeItem(item.id),
                        );
                      },
                    ),
                  ),
                ],
              );
            }

            return const Center(child: Text('Ошибка загрузки'));
          },
        ),
      ),
    );
  }
}
