import 'package:flutter/material.dart';
import 'package:talas_jarnama/core/theme/app_colors.dart';

class AppTextStyles {
  static final h1 = TextStyle(
    fontSize: 24,
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  static final h2 = TextStyle(
    fontSize: 20,
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );
  static final h3 = TextStyle(
    fontSize: 16,
    fontFamily: 'Montserrat',
    color: Colors.black,
    fontWeight: FontWeight.w600,
  );
  static final button = TextStyle(
    fontSize: 16,
    fontFamily: 'Montserrat',
    color: Colors.white,
    fontWeight: FontWeight.w600,
  );
  static final text = TextStyle(
    fontSize: 14,
    fontFamily: 'Inter',
    color: Colors.black,
    fontWeight: FontWeight.w400,
  );

  static final price = TextStyle(
    fontSize: 18,
    fontFamily: 'Inter',
    color: Colors.black,
    fontWeight: FontWeight.w700,
  );
  static final registrationInput = TextStyle(
    fontSize: 14,
    fontFamily: 'Montserrat',
    color: AppColors.mediumGrey,
  );
  static final body = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 14,
    color: AppColors.mediumGrey,
  );

  static const TextStyle oldPrice = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.red,
    decoration: TextDecoration.lineThrough,
    decorationColor: Colors.red,
  );
  static final sptext = TextStyle(
    fontSize: 20,
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );
}
