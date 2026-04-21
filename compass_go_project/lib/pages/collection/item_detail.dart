import 'package:compass_go_project/widgets/print_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:compass_go_project/app_state.dart';
import 'package:compass_go_project/utils/icon_registry.dart';
import 'package:compass_go_project/widgets/header_bar.dart';
import 'package:compass_go_project/widgets/back_button.dart';
import 'package:compass_go_project/widgets/icon_box.dart';
import 'package:compass_go_project/widgets/count_box.dart';
import 'package:compass_go_project/widgets/detail_box.dart';
import 'package:compass_go_project/widgets/item_detail_content.dart';
import 'package:compass_go_project/widgets/print_confirmation_dialog.dart';

class ItemDetailPage extends StatelessWidget {
  const ItemDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    final String itemId = ModalRoute.of(context)!.settings.arguments as String;

    final item = appState.getItem(itemId);
    final count = appState.getItemCount(itemId);

    final recipe = item.type.name == "blueprint"
        ? appState.getRecipeByBlueprint(itemId)
        : null;

    final canCraft = recipe == null
        ? false
        : [
            // Research requirement
            appState.getItemCount("research") >=
                appState.getResearchCost(itemId),

            // Material requirements
            ...recipe.materials.entries.map((e) {
              return appState.getItemCount(e.key) >= e.value;
            }),
          ].every((ok) => ok);

    return Scaffold(
      body: Stack(
        children: [
          /// 📱 CONTENT AREA (safe area applied here ONLY)
          SafeArea(
            child: Column(
              children: [
                HeaderBar(title: item.name),

                const SizedBox(height: 24),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Column(
                      children: [
                        ItemIconBox(icon: IconRegistry.resolve(item.iconPath)),

                        const SizedBox(height: 32),

                        ItemCountBox(value: count),

                        const SizedBox(height: 32),

                        ItemDetailBox(child: ItemDetailContent(item: item)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// 🔙 BACK BUTTON (OUTSIDE SAFE AREA CONTROL)
          const MyBackButton(),
          if (item.type.name == "blueprint")
            PrintButton(
              enabled: canCraft,
              onPressed: canCraft
                  ? () => showPrintConfirmationDialog(context, itemId)
                  : null,
            ),
        ],
      ),
    );
  }
}
