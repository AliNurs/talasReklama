import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/home/presentation/cubit/home_cubit.dart';
import 'package:talas_jarnama/features/home/presentation/cubit/home_state.dart';
import 'package:talas_jarnama/features/home/presentation/widgets/build_ad_grid.dart';
import 'package:talas_jarnama/features/main/presentation/pages/main_nav_bar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Талас реклама', style: AppTextStyles.h1),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              icon: SvgPicture.asset(
                'assets/icons/search.svg',
                width: screenWidth > 600 ? 40 : 32,
                height: screenWidth > 600 ? 40 : 32,
                color: Colors.black,
              ),
              onPressed: () {
                MainNavBar.of(context)?.openSearch();
              },
            ),
          ),
        ],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          } else if (state is HomeError) {
            return Center(child: Text(state.message));
          } else if (state is HomeLoaded) {
            return RefreshIndicator(
              onRefresh: () => context.read<HomeCubit>().fetchAds(),
              color: AppColors.primary,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  double horizontalPadding = constraints.maxWidth > 600
                      ? 16.0
                      : 8.0;

                  return Padding(
                    padding: EdgeInsets.only(
                      top: 16,
                      left: horizontalPadding,
                      right: horizontalPadding,
                    ),
                    child: BuildAdGrid(
                      ads: state.ads,
                      crossAxisCount: constraints.maxWidth > 900
                          ? 4
                          : (constraints.maxWidth > 600 ? 3 : 2),
                    ),
                  );
                },
              ),
            );
          } else if (state is HomeEmpty) {
            return const Center(child: Text("Жарыялар жок"));
          }
          return const SizedBox();
        },
      ),
    );
  }
}
