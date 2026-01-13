import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/features/basket/presentation/cubit/basket_cubit.dart';
import 'package:talas_jarnama/features/basket/presentation/cubit/basket_state.dart';
import 'package:talas_jarnama/features/basket/presentation/widgets/widgets.dart';

class BasketPage extends StatelessWidget {
  const BasketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          BlocBuilder<BasketCubit, BasketState>(
            builder: (context, state) {
              if (state is BasketEmpty ||
                  state is BasketInitial ||
                  state is BasketLoading) {
                return const SizedBox.shrink();
              }

              return TextButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => ClearAllBasket(
                      onClear: () =>
                          context.read<BasketCubit>().clearFavorites(),
                    ),
                  );
                },
                child: const Text(
                  'Очистить всё',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    color: AppColors.primary,
                    fontSize: 16,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await context.read<BasketCubit>().loadBasket();
        },
        child: BlocBuilder<BasketCubit, BasketState>(
          builder: (context, state) {
            if (state is BasketLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is BasketEmpty || state is BasketInitial) {
              // Для pull-to-refresh нужен scrollable widget даже когда пусто
              return const CustomScrollView(
                slivers: [
                  SliverFillRemaining(
                    child: Center(child: EmptyFavoritesScreen()),
                  ),
                ],
              );
            }

            if (state is BasketLoaded) {
              return GridView.builder(
                padding: const EdgeInsets.all(12),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.52,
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
              );
            }

            return const Center(child: Text('Ошибка загрузки'));
          },
        ),
      ),
    );
  }
}
