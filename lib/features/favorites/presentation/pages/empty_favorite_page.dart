import 'package:flutter/material.dart';

class EmptyFavoritePage extends StatelessWidget {
  const EmptyFavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Image(
              image: AssetImage('assets/images/cart.png'),
              width: 257,
              height: 241,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 24),
            Text(
              'Здесь будут ваши\nизбранные объявления',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontWeight: FontWeight.w600,
                fontSize: 24,
                color: Color(0xFF1A1A1A),
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Сохраняйте товары в «Избранное» и\nследите за их интересом.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Color(0xFFA3A3A3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
