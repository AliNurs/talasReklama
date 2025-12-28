import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/basket/presentation/cubit/basket_cubit.dart';
import 'package:talas_jarnama/features/basket/presentation/cubit/basket_state.dart';
import 'package:talas_jarnama/features/basket/presentation/widgets/widgets.dart';

class BasketPage extends StatelessWidget {
  const BasketPage({super.key});

  final bool isGuest = false; //  true для теста гостя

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
          title: Text('Сохранённые объявления', style: AppTextStyles.h3),
          centerTitle: true,

          backgroundColor: Colors.white,
          elevation: 0,
        ),

        body: const Center(child: GuestScreen()),
      );
    }

    return BlocProvider(
      create: (_) => BasketCubit()..loadBasket(),
      child: Scaffold(
        backgroundColor: Colors.white,

        // appBar: AppBar(
        //   leading: IconButton(
        //     onPressed: () {
        //       context.go('/main_nav_bar');
        //     },
        //     icon: Icon(Icons.arrow_back_ios, size: 32),
        //   ),
        //   title: Text('Сохранённые объявления', style: AppTextStyles.h3),
        //   centerTitle: true,

        //   backgroundColor: Colors.white,
        //   elevation: 0,
        // ),
        body: SafeArea(
          child: BlocBuilder<BasketCubit, BasketState>(
            builder: (context, state) {
              if (state is BasketLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is BasketEmpty || state is BasketInitial) {
                return const Center(child: EmptyFavoritesScreen());
              }

              if (state is BasketLoaded) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (_) => ClearAllBasket(
                                  onClear: () => context
                                      .read<BasketCubit>()
                                      .clearFavorites(),
                                ),
                              );
                            },
                            child: Text(
                              'Очистить всё',
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                color: AppColors.primary,
                                fontSize: 16,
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
                          return BasketItemCard(
                            item: item,
                            onRemove: () =>
                                context.read<BasketCubit>().removeItem(item.id),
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
      ),
    );
  }
}
