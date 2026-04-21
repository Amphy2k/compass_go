import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:compass_go_project/app_state.dart';
import 'package:compass_go_project/pages/collection/collection.dart';

class FinishButton extends StatelessWidget {
  const FinishButton({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    final isComplete = appState.activePrintJob?.isCompleted == true;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 50),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: isComplete
              ? () {
                  appState.finishPrint();

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const Collection()),
                  );
                }
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: isComplete ? Colors.indigo : Colors.grey,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          child: const Text(
            "Finish",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}
