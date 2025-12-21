import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:talas_jarnama/features/home/presentation/cubit/home_cubit.dart';
import 'package:talas_jarnama/features/home/presentation/cubit/home_state.dart';
import 'package:talas_jarnama/features/home/presentation/widgets/build_ad_grid.dart';
import 'package:talas_jarnama/features/home/presentation/widgets/build_empty_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. fetchAds() башында бир жолу чакырылышы керек
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          // AppBar логикасы: Loaded учурунда гана чыгат
          appBar: (state is HomeLoaded)
              ? AppBar(
                  title: const Text(
                    'Талас реклама',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  backgroundColor: Colors.white,
                  elevation: 0,
                  actions: [
                    IconButton(
                      icon: Image.asset(
                        'assets/icons/notification.png',
                        width: 17,
                        height: 21,
                      ),
                      onPressed: () {},
                    ),
                  ],
                )
              : null,

          body: RefreshIndicator(
            onRefresh: () => context.read<HomeCubit>().fetchAds(),
            color: Colors.orange,
            // БУЛ ЖЕРДЕ: state'ти түздөн-түз текшерип, тиешелүү виджетти кайтарабыз
            child: _buildContent(state),
          ),
        );
      },
    );
  }

  Widget _buildContent(HomeState state) {
    if (state is HomeLoading) {
      // Loading учурунда RefreshIndicator иштеп жатканда спиннерди ортого чыгарабыз
      return const Center(
        child: CircularProgressIndicator(color: Colors.orange),
      );
    } else if (state is HomeEmpty) {
      // Маанилүү: BuildEmptyState өзү ListView болгондуктан, аны бул жерде жөн эле чакырабыз
      return const BuildEmptyState();
    } else if (state is HomeLoaded) {
      return BuildAdGrid(ads: state.ads);
    } else if (state is HomeError) {
      // Ката учурунда да скролл болушу үчүн ListView менен ороп койдук
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(height: 500, child: Center(child: Text(state.message))),
        ],
      );
    }
    return const SizedBox();
  }
}
