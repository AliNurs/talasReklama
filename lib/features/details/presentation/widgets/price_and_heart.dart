import 'package:flutter/material.dart';

class PriceAndHeart extends StatelessWidget {
  const PriceAndHeart({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "510 с",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Colors.black,
            letterSpacing: 0,
          ),
        ),
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: const Icon(
            Icons.favorite_border_outlined,
            color: Color(0xFF1A1A1A),
            size: 32,
          ),
          onPressed: () {},
        ),
      ],
    );
  }
}
