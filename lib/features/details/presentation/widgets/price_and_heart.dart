import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
        Row(
          children: [
            Text(
              double.tryParse(price) != null
                  ? (double.parse(price) % 1 == 0
                        ? double.parse(price).toStringAsFixed(0)
                        : double.parse(price).toStringAsFixed(2))
                  : price,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: Colors.black,
                letterSpacing: 0,
              ),
            ),
            const SizedBox(width: 4),

            SvgPicture.asset(
              alignment: Alignment.bottomCenter,
              'assets/icons/som.svg',
              width: 12,
              color: Colors.black,
            ),
          ],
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
