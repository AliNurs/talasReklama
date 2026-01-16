// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:talas_jarnama/core/theme/app_colors.dart';
// import 'package:talas_jarnama/features/basket/presentation/cubit/basket_cubit.dart';
// import 'package:talas_jarnama/features/basket/presentation/cubit/basket_state.dart';
// import 'package:talas_jarnama/features/basket/presentation/widgets/widgets.dart';

// class BasketPage extends StatelessWidget {
//   const BasketPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<BasketCubit, BasketState>(
//       builder: (context, state) {
//         return Scaffold(
//           appBar: AppBar(
//             backgroundColor: Colors.white,
//             elevation: 0,
//             actions: [
//               BlocBuilder<BasketCubit, BasketState>(
//                 builder: (context, state) {
//                   if (state is BasketEmpty ||
//                       state is BasketInitial ||
//                       state is BasketLoading) {
//                     return const SizedBox.shrink();
//                   }
//                   return TextButton(
//                     onPressed: () {
//                       showDialog(
//                         context: context,
//                         builder: (_) => ClearAllBasket(
//                           onClear: () =>
//                               context.read<BasketCubit>().clearFavorites(),
//                         ),
//                       );
//                     },
//                     child: const Text(
//                       'Очистить всё',
//                       style: TextStyle(
//                         fontFamily: 'Montserrat',
//                         color: AppColors.primary,
//                         fontSize: 16,
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//           body: Stack(
//             children: [
//               _Content(state: state),
//               if (state is BasketLoading)
//                 const Positioned.fill(child: AppLoader()),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// class _Content extends StatelessWidget {
//   final BasketState state;

//   const _Content({required this.state});

//   @override
//   Widget build(BuildContext context) {
//     return RefreshIndicator(
//       color: AppColors.primary,
//       onRefresh: () async {
//         await context.read<BasketCubit>().loadBasket(isRefresh: true);
//       },
//       child: _Scrollable(state: state),
//     );
//   }
// }

// class _Scrollable extends StatelessWidget {
//   final BasketState state;

//   const _Scrollable({required this.state});

//   @override
//   Widget build(BuildContext context) {
//     if (state is BasketEmpty || state is BasketInitial) {
//       return const CustomScrollView(
//         physics: AlwaysScrollableScrollPhysics(),
//         slivers: [
//           SliverFillRemaining(child: Center(child: EmptyFavoritesScreen())),
//         ],
//       );
//     }

//     if (state is BasketLoaded || state is BasketRefreshing) {
//       final items = (state as dynamic).items;

//       return GridView.builder(
//         physics: const AlwaysScrollableScrollPhysics(),
//         padding: const EdgeInsets.all(12),
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           mainAxisSpacing: 16,
//           crossAxisSpacing: 12,
//           childAspectRatio: 0.52,
//         ),
//         itemCount: items.length,
//         itemBuilder: (_, i) => BasketItemCard(
//           item: items[i],

//           onRemove: () => context.read<BasketCubit>().removeItem(items[i].id),
//         ),
//       );
//     }

//     // fallback (никогда не должен быть пустым)
//     return const SizedBox.shrink();
//   }
// }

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
        backgroundColor: Colors.white,
        color: AppColors.primary,
        onRefresh: () async {
          await context.read<BasketCubit>().loadBasket();
        },
        child: BlocBuilder<BasketCubit, BasketState>(
          builder: (context, state) {
            if (state is BasketLoading) {
              return const Positioned.fill(child: AppLoader());
            }

            if (state is BasketEmpty || state is BasketInitial) {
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

            return const Center(
              child: Text('Наверное, у вас проблема со связью'),
            );
          },
        ),
      ),
    );
  }
}

class AppLoader extends StatefulWidget {
  const AppLoader({super.key});

  @override
  State<AppLoader> createState() => _AppLoaderState();
}

class _AppLoaderState extends State<AppLoader> {
  bool _visible = true;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          _visible = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_visible) {
      return const SizedBox.shrink();
    }

    return const ColoredBox(
      color: Colors.white,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _Spinner(),
            SizedBox(height: 16),
            Text(
              'Загрузка...',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

class _Spinner extends StatefulWidget {
  const _Spinner();

  @override
  State<_Spinner> createState() => _SpinnerState();
}

class _SpinnerState extends State<_Spinner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: const SizedBox(
        width: 48,
        height: 48,
        child: CircularProgressIndicator(strokeWidth: 4, color: Colors.orange),
      ),
    );
  }
}
