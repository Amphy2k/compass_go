import 'package:flutter/material.dart';

import 'package:compass_go_project/models/collection_tabs.dart';

class CollectionEmptyState extends StatelessWidget {
  final CollectionTab tab;

  const CollectionEmptyState({super.key, required this.tab});

  String getMessage() {
    switch (tab) {
      case CollectionTab.icons:
        return "No icons yet.\nUnlock vaults and craft them.";

      case CollectionTab.resources:
        return "No resources.\nExplore the map and open vaults.";

      case CollectionTab.blueprints:
        return "No blueprints.\nFind them inside vaults.";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          getMessage(),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
