import 'package:compass_go_project/utils/collection_tab_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:compass_go_project/app_state.dart';
import 'package:compass_go_project/models/collection_tabs.dart';
import 'package:compass_go_project/widgets/collection_navigation.dart';
import 'package:compass_go_project/widgets/header_bar.dart';
import 'package:compass_go_project/widgets/collection_grid.dart';
import 'package:compass_go_project/widgets/collection_empty_state.dart';

class Collection extends StatefulWidget {
  const Collection({super.key});

  @override
  State<Collection> createState() => _CollectionState();
}

class _CollectionState extends State<Collection> {
  CollectionTab currentTab = CollectionTab.icons;

  void goLeft() {
    setState(() {
      currentTab = CollectionTabController.previous(currentTab);
    });
  }

  void goRight() {
    setState(() {
      currentTab = CollectionTabController.next(currentTab);
    });
  }

  String getTabTitle() {
    switch (currentTab) {
      case CollectionTab.icons:
        return "Icons";
      case CollectionTab.resources:
        return "Resources";
      case CollectionTab.blueprints:
        return "Blueprints";
    }
  }

  List<Map<String, dynamic>> getItemsForTab(AppState appState) {
    switch (currentTab) {
      case CollectionTab.resources:
        return buildCollectionItems(appState, "resource");

      case CollectionTab.blueprints:
        return buildCollectionItems(appState, "blueprint");

      case CollectionTab.icons:
        return buildCollectionItems(appState, "icon");
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final items = getItemsForTab(appState);

    return Scaffold(
      body: Column(
        children: [
          /// 🔝 Header (always visible)
          HeaderBar(title: getTabTitle()),

          /// 🧱 Body (either grid or empty state)
          Expanded(
            child: items.isEmpty
                ? CollectionEmptyState(tab: currentTab)
                : CollectionGrid(
                    items: items,
                    onItemTap: (itemId) {
                      Navigator.pushNamed(
                        context,
                        '/collection/details',
                        arguments: itemId,
                      );
                    },
                  ),
          ),

          /// 🔻 Navigation (always visible)
          CollectionNavigation(
            onLeft: goLeft,
            onRight: goRight,
            onHome: () {
              Navigator.pushReplacementNamed(context, '/map');
            },
          ),
        ],
      ),
    );
  }
}

List<Map<String, dynamic>> buildCollectionItems(
  AppState appState,
  String type,
) {
  final items = appState.items.values;

  return items
      .where((item) => item.type.name == type)
      .where((item) => appState.getItemCount(item.id) > 0)
      .map((item) {
        return {
          "id": item.id,
          "name": item.name,
          "amount": appState.getItemCount(item.id),
        };
      })
      .toList();
}
