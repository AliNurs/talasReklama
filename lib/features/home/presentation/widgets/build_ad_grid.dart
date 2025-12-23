import 'package:flutter/material.dart';
import 'package:talas_jarnama/features/home/presentation/widgets/ad_card.dart';

class BuildAdGrid extends StatelessWidget {
  const BuildAdGrid({super.key, required this.ads});

  final List<String> ads;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      //physics: Маалымат аз болсо да, экранды ылдый тартып жаңыртканга мүмкүнчүлүк берет
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 10,
        childAspectRatio: 0.50,
      ),
      itemCount: ads.length,
      itemBuilder: (context, index) => const AdCard(),
    );
  }
}


 // Widget build(BuildContext context) {
  //   return GridView.builder(
  //     padding: const EdgeInsets.all(10),
  //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //       crossAxisCount: 2,
  //       mainAxisSpacing: 16,
  //       crossAxisSpacing: 12,
  //       childAspectRatio:
  //           0.50, // Бул маанини азайтсак, карточка ылдый карай узарат
  //     ),
  //     itemCount: ads.length,
  //     itemBuilder: (context, index) => const AdCard(),
  //   );
  // }