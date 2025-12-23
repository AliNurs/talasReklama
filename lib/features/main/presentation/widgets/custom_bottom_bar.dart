import 'package:flutter/material.dart';
import 'package:talas_jarnama/features/main/presentation/widgets/my_shape.dart';
import 'package:talas_jarnama/features/main/presentation/widgets/nav_icon.dart';

class CustomBottomBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 75,
      width: 375,
      child: CustomPaint(
        painter: MyShape(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              NavIcon(
                
                icon: 'assets/icons/home.svg',
                index: 0,
                currentIndex: currentIndex,
                onTap: onTap,
              ),

              NavIcon(
                icon: 'assets/icons/search.svg',
                index: 1,
                currentIndex: currentIndex,
                onTap: onTap,
              ),

              const SizedBox(width: 40), // FAB боштук

              NavIcon(
                icon: 'assets/icons/chat.svg',
                index: 3,
                currentIndex: currentIndex,
                onTap: onTap,
              ),

              NavIcon(
                icon: 'assets/icons/user.svg',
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
