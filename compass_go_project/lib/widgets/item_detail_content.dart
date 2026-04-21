import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:compass_go_project/app_state.dart';
import 'package:compass_go_project/models/item_definitions.dart';
import 'package:compass_go_project/widgets/blueprint_content.dart';

class ItemDetailContent extends StatelessWidget {
  final ItemDefinition item;

  const ItemDetailContent({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    Provider.of<AppState>(context);

    switch (item.type) {
      case ItemType.blueprint:
        return BlueprintContent(itemId: item.id);

      default:
        return Text(
          item.description,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 17,
            height: 1.4,
          ),
        );
    }
  }
}
