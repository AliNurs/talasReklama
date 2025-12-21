import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class NavIcon extends StatelessWidget {
  final String icon;
  final int index;
  final int currentIndex;
  final Function(int) onTap;

  const NavIcon({
    required this.icon,
    required this.index,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: SvgPicture.asset(
        icon,
        width: 34,
        height: 34,
        colorFilter: ColorFilter.mode(
          isActive ? AppColors.primary : Colors.grey,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
