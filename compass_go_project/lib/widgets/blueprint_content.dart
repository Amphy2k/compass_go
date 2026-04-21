import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:compass_go_project/app_state.dart';

class _Requirement {
  final String name;
  final String id;
  final int required;
  final int owned;

  _Requirement({
    required this.name,
    required this.id,
    required this.required,
    required this.owned,
  });
}

class BlueprintContent extends StatelessWidget {
  final String itemId;

  const BlueprintContent({super.key, required this.itemId});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    final recipe = appState.getRecipeByBlueprint(itemId);

    if (recipe == null) {
      return const Text("No recipe found", style: TextStyle(color: Colors.red));
    }

    final researchCost = appState.getResearchCost(itemId);
    final researchOwned = appState.getItemCount("research");

    final requirements = <_Requirement>[
      _Requirement(
        name: "Research",
        id: "research",
        required: researchCost,
        owned: researchOwned,
      ),

      ...recipe.materials.entries.map((entry) {
        final material = appState.getItem(entry.key);

        return _Requirement(
          name: material.name,
          id: entry.key,
          required: entry.value,
          owned: appState.getItemCount(entry.key),
        );
      }),
    ];

    requirements.every((r) => r.owned >= r.required);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Center(
          child: Text(
            "Printing Materials",
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
        ),

        const SizedBox(height: 4),

        ...requirements.map((req) {
          final hasEnough = req.owned >= req.required;

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(req.name, style: const TextStyle(fontSize: 15)),
                Text(
                  "${req.owned} / ${req.required}",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: hasEnough ? Colors.green : Colors.red,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
