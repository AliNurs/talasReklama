import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';
import 'package:talas_jarnama/core/theme/app_text_styles.dart';

import '../onboard_prefs.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 3), () async {
      if (!mounted) return;

      bool isOnboardingCompleted =
          await OnboardingPreferences.isOnboardingCompleted();

      if (isOnboardingCompleted) {
        context.go('/main_nav_bar');
      } else {
        context.go('/onboarding');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/icons/logotalas.svg',
                  color: AppColors.white,
                  width: 375,
                  height: 375,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 200),
                Text('Издегениң табасын!', style: AppTextStyles.sptext),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
