import 'package:flutter/material.dart';
import 'package:talas_jarnama/features/home/presentation/cubit/home_state.dart';
import 'package:talas_jarnama/features/home/presentation/widgets/build_ad_grid.dart';

class BuildBody extends StatelessWidget {
  const BuildBody({super.key, required this.state});

  final HomeState state;

  @override
  Widget build(BuildContext context) {
    if (state is HomeLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.orange),
      );
    }

    if (state is HomeLoaded) {
      final loadedState = state as HomeLoaded;
      final double width = MediaQuery.of(context).size.width;

      return BuildAdGrid(
        ads: loadedState.ads,
        crossAxisCount: width > 600 ? 3 : 2,
      );
    }

    if (state is HomeError) {
      final errorState = state as HomeError;
      return Center(child: Text(errorState.message));
    }

    if (state is HomeEmpty) {
      return const Center(child: Text("Жарыялар жок"));
    }

    return const SizedBox();
  }
}
