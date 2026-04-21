import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:compass_go_project/app_state.dart';

void showPrintConfirmationDialog(BuildContext context, String itemId) {
  final appState = Provider.of<AppState>(context, listen: false);

  final recipe = appState.getRecipeByBlueprint(itemId);

  final outputItem = appState.getItem(recipe!.outputId);
  final printTime = appState.getPrintTime(itemId);

  String formatMinutes(int minutes) {
    return minutes == 1 ? "minute" : "minutes";
  }

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Center(
          child: Text(
            "Confirm Print",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        content: Text(
          "You are about to print the ${outputItem.name} Icon.\n\n"
          "This will consume all required resources including the blueprint.\n\n"
          "This will take $printTime ${formatMinutes(printTime)} and can't be undone.",
          style: const TextStyle(height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              final appState = Provider.of<AppState>(context, listen: false);

              appState.startPrint(itemId);

              Navigator.pop(context);

              Navigator.pushNamed(context, '/collection/printing');
            },
            child: const Text("Confirm"),
          ),
        ],
      );
    },
  );
}
