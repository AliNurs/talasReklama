import 'package:flutter/material.dart';
import 'package:talas_jarnama/features/home/data/models/ad_model.dart';
import 'ad_card.dart';

class BuildAdGrid extends StatelessWidget {
  final List<AdModel> ads;
  final int crossAxisCount;

  const BuildAdGrid({
    super.key,
    required this.ads,
    required this.crossAxisCount,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: ads.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.52,
      ),
      itemBuilder: (context, index) {
        return AdCard(ad: ads[index]);
      },
    );
  }
}
