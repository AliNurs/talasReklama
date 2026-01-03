import 'package:flutter/material.dart';
import 'package:talas_jarnama/features/favorites/presentation/widgets/add_cards.dart';

class BuildGrid extends StatelessWidget {
  const BuildGrid({super.key, required this.ads});

  final List<String> ads;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      //physics: Маалымат аз болсо да, экранды ылдый тартып жаңыртканга мүмкүнчүлүк берет
      physics: const AlwaysScrollableScrollPhysics(),
      //padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 15,
        crossAxisSpacing: 14,
        childAspectRatio: 0.50,
      ),
      itemCount: ads.length,
      itemBuilder: (context, index) => const AddCards(),
    );
  }
}
