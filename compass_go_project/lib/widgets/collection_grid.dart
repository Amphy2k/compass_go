import 'package:flutter/material.dart';

import 'package:compass_go_project/widgets/collection_item_box.dart';

class CollectionGrid extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  final void Function(String itemId)? onItemTap;

  const CollectionGrid({super.key, required this.items, this.onItemTap});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Center(
        child: Text("No items yet", style: TextStyle(color: Colors.white70)),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.7,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        return CollectionItemBox(
          item: item,
          onTap: () => onItemTap?.call(item["id"]),
        );
      },
    );
  }
}
