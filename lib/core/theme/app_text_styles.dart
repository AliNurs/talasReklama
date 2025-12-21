import 'package:flutter/material.dart';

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
  static final body = TextStyle(fontFamily: 'Nunito', fontSize: 14);
  static final nunito24 = TextStyle(
    fontSize: 24,
    fontFamily: 'Nunito',
    color: Colors.black,
    fontWeight: FontWeight.normal,
  );
  static final nunito24Bold = TextStyle(
    fontSize: 24,
    fontFamily: 'Nunito',
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );
  static final button = TextStyle(
    fontSize: 16,
    fontFamily: 'Nunito',
    color: Colors.white,
    fontWeight: FontWeight.bold,
  );
  static final nunito16 = TextStyle(
    fontSize: 16,
    fontFamily: 'Nunito',
    color: Colors.black,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle price = TextStyle(
    fontFamily: 'Nunito',
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

  static const TextStyle oldPrice = TextStyle(
    fontFamily: 'Nunito',
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.red,
    decoration: TextDecoration.lineThrough,
    decorationColor: Colors.red,
  );

  static TextStyle? get nunito20w700 => null;
}
