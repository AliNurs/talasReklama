import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/ad_entity.dart';
import 'action_row.dart';

class AdCard extends StatelessWidget {
  final AdEntity ad;
  final Widget widget;
  const AdCard({super.key, required this.ad, required this.widget});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),

            child: Stack(
              children: [
                AspectRatio(
                  aspectRatio: 0.93,
                  child: Bounceable(
                    onTap: () {
                      context.push('/detail', extra: ad);
                    },
                    child: Image.network(
                      ad.images.isNotEmpty
                          ? ad.images.first
                          : 'https://i0.wp.com/picjumbo.com/wp-content/uploads/tiger-eyes-looking-from-the-bushes-free-image.jpeg?resize=350%2C200&ssl=1',
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                ),
                Positioned(top: 10, left: 10, child: widget),
              ],
            ),
          ),

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                Text(
                  double.tryParse(ad.price) != null
                      ? (double.parse(ad.price) % 1 == 0
                            ? double.parse(ad.price).toStringAsFixed(0)
                            : double.parse(ad.price).toStringAsFixed(2))
                      : ad.price,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(width: 4),

                SvgPicture.asset(
                  alignment: Alignment.bottomCenter,
                  'assets/icons/som.svg',
                  width: 10,
                  color: Colors.black,
                ),
              ],
            ),
          ),

          const SizedBox(height: 6),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              ad.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),

          const SizedBox(height: 6),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              ad.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.grey),
            ),
          ),

          const Spacer(),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 10),
            child: AdActionsRow(ad: ad),
          ),
        ],
      ),
    );
  }
}
