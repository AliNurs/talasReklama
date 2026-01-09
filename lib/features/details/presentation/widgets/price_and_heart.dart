import 'package:flutter/material.dart';

class PriceAndHeart extends StatelessWidget {
  final String price;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;

  const PriceAndHeart({
    super.key,
    required this.price,
    this.isFavorite = false,
    this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "$price с",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Colors.black,
            letterSpacing: 0,
          ),
        ),
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border_outlined,
            color: isFavorite ? Colors.red : const Color(0xFF1A1A1A),
            size: 32,
          ),
          onPressed: onFavoriteTap,
        ),
      ],
    );
  }
}
