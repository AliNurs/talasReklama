// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:talas_jarnama/features/home/presentation/cubit/home_cubit.dart';
// import 'package:talas_jarnama/features/home/presentation/cubit/home_state.dart';
// import 'package:talas_jarnama/features/home/presentation/widgets/build_ad_grid.dart';

// class BuildBody extends StatelessWidget {
//   const BuildBody({
//     super.key,
//     required this.state, // Контекстти бул жерден алып салдык
//   });

//   final HomeState state;

//   @override
//   Widget build(BuildContext context) {
//     // Контекст бул жерден өзү келет
//     if (state is HomeLoading) {
//       return const Center(
//         child: CircularProgressIndicator(color: Colors.orange),
//       );
//     }

//     if (state is HomeLoaded) {
//       final loadedState = state as HomeLoaded;
//       return RefreshIndicator(
//         onRefresh: () => context.read<HomeCubit>().fetchAds(),
//         child: BuildAdGrid(ads: loadedState.ads),
//       );
//     }
//     // ... калган абалдар (HomeEmpty, HomeError)
//     return const SizedBox();
//   }
// }
