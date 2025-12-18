import 'package:flutter/material.dart';

class RecentSearchesList extends StatelessWidget {
  final List<String> recentSearches;
  final Function(String) onSearchTap;

  const RecentSearchesList({
    super.key,
    required this.recentSearches,
    required this.onSearchTap,
  });

  @override
  Widget build(BuildContext context) {
    if (recentSearches.isEmpty) {
      return const SizedBox();
    }
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      children: [
        const Text(
          'Недавние поиски',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 16),
        ...recentSearches.map(
          (search) => InkWell(
            onTap: () => onSearchTap(search),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
              child: Row(
                children: [
                  Icon(Icons.history, color: Colors.grey.shade600, size: 22),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      search,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  Icon(Icons.north_west, color: Colors.grey.shade400, size: 18),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
