import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';
import 'package:talas_jarnama/features/home/presentation/widgets/build_ad_grid.dart';
import 'package:talas_jarnama/features/main/presentation/pages/main_nav_bar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Талас реклама', style: AppTextStyles.h1),
        centerTitle: true,

        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: SvgPicture.asset(
              'assets/icons/search.svg',
              width: 32,
              height: 32,
              color: Colors.black,
            ),
            onPressed: () {
              MainNavBar.of(context)?.openSearch();
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // Жөн гана жүктөө имитациясы
          await Future.delayed(const Duration(seconds: 1));
        },
        color: AppColors.primary,
        child: Padding(
          padding: const EdgeInsets.only(top: 16),
          child: BuildAdGrid(ads: List.generate(10, (index) => "Ad $index")),
        ),
      ),
    );
  }
}
