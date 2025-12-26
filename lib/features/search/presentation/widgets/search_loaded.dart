import 'package:flutter/material.dart';
import 'package:talas_jarnama/features/search/domain/entities/search_entity.dart';
import 'package:talas_jarnama/features/search/presentation/widgets/search_item_card.dart';

class SearchLoadedWidget extends StatelessWidget {
  final List<SearchItemEntity> items;
  const SearchLoadedWidget({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 12,
        childAspectRatio: 0.50,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) => SearchItemCard(item: items[i]),
    );
  }
}
