import 'package:flutter/material.dart';

class MyShape extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1E1E1E)
      ..style = PaintingStyle.fill;

    final centerX = size.width / 2;

    const double domeHeight = 50;
    const double domeWidth = 80;

    const double sideCurve = 40; // 👈 ЭКИ ЧЕТТИ ЖАЙЫК КЫЛАТ
    const double inset = 16;
    const double smooth = 28;

    final path = Path();

    // 🔹 СОЛ ҮСТҮ ЖАЙЫК БАШТАЛАТ
    path.moveTo(0, sideCurve);
    path.quadraticBezierTo(0, 0, sideCurve, 0);

    // сол жак (куполго чейин)
    path.lineTo(centerX - domeWidth - smooth, 0);

    // 🔹 ИЧКЕ КИРИШ
    path.quadraticBezierTo(
      centerX - domeWidth - inset,
      0,
      centerX - domeWidth + inset,
      -2,
    );

    // 🔹 КУПОЛГО ЖАЙ КӨТӨРҮЛҮҮ
    path.cubicTo(
      centerX - domeWidth * 0.75,
      0,
      centerX - domeWidth * 0.5,
      -domeHeight,
      centerX,
      -domeHeight,
    );

    // 🔹 КУПОЛДОН ЖАЙ ТҮШҮҮ
    path.cubicTo(
      centerX + domeWidth * 0.5,
      -domeHeight,
      centerX + domeWidth * 0.75,
      0,
      centerX + domeWidth - inset,
      -2,
    );

    // 🔹 СЫРТКА ЧЫГУУ
    path.quadraticBezierTo(
      centerX + domeWidth + inset,
      0,
      centerX + domeWidth + smooth,
      0,
    );

    // 🔹 ОҢ ҮСТҮ ЖАЙЫК АЯКТАЙТ
    path.lineTo(size.width - sideCurve, 0);
    path.quadraticBezierTo(
      size.width,
      0,
      size.width,
      sideCurve,
    );

    // асты
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawShadow(path, Colors.black, 5, true);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
