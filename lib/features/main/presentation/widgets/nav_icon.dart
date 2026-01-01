import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class NavIcon extends StatelessWidget {
  final String icon;
  final String label;
  final int index;
  final int currentIndex;
  final Function(int) onTap;

  const NavIcon({
    super.key,
    required this.icon,
    required this.label,
    required this.index,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isActive = currentIndex == index;

    final Color activeColor = AppColors.primary;
    final Color inactiveColor = Colors.grey;
    final Color inactiveTextColor = Colors.black;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.translucent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ICON
          SvgPicture.asset(
            icon,
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(
              isActive ? activeColor : inactiveColor,
              BlendMode.srcIn,
            ),
          ),

          const SizedBox(height: 4),

          // TEXT
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: isActive ? activeColor : inactiveTextColor,
            ),
          ),
        ],
      ),
    );
  }
}
