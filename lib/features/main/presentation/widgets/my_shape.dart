import 'package:flutter/material.dart';

class MyShape extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1C1C1E)
      ..style = PaintingStyle.fill;

    final centerX = size.width / 2;

    const double domeHeight = 32;
    const double domeWidth = 36;
    const double smooth = 12;

    const double leftRadius = 32;
    const double rightRadius = 22;

    final path = Path();

    path.moveTo(0, leftRadius);
    path.quadraticBezierTo(0, 0, leftRadius, 0);

    path.lineTo(centerX - domeWidth - smooth, 0);

    path.cubicTo(
      centerX - domeWidth,
      0,
      centerX - domeWidth,
      -domeHeight,
      centerX,
      -domeHeight,
    );
    path.cubicTo(
      centerX + domeWidth,
      -domeHeight,
      centerX + domeWidth,
      0,
      centerX + domeWidth + smooth,
      0,
    );

    path.lineTo(size.width - rightRadius, 0);
    path.quadraticBezierTo(size.width, 0, size.width, rightRadius);

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawShadow(path, Colors.black.withOpacity(0.35), 6, true);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
