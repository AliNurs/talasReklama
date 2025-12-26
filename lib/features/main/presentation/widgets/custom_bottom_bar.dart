import 'package:flutter/material.dart';
import 'package:talas_jarnama/features/main/presentation/widgets/my_shape.dart';
import 'package:talas_jarnama/features/main/presentation/widgets/nav_icon.dart';

class CustomBottomBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      height: 75,
      width: width,
      child: CustomPaint(
        painter: MyShape(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              NavIcon(
                icon: 'assets/icons/home.svg',
                label: 'Объявления',
                index: 0,
                currentIndex: currentIndex,
                onTap: onTap,
              ),
              NavIcon(
                icon: 'assets/icons/heartbottomnavbar.svg',
                label: 'Избранное',
                index: 1,
                currentIndex: currentIndex,
                onTap: onTap,
              ),

              const SizedBox(width: 40),

              NavIcon(
                icon: 'assets/icons/chat.svg',
                label: 'Чат',
                index: 3,
                currentIndex: currentIndex,
                onTap: onTap,
              ),
              NavIcon(
                icon: 'assets/icons/user.svg',
                label: 'Профиль',
                index: 4,
                currentIndex: currentIndex,
                onTap: onTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
