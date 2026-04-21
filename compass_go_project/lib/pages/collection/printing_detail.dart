import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:compass_go_project/app_state.dart';
import 'package:compass_go_project/utils/icon_registry.dart';
import 'package:compass_go_project/widgets/header_bar.dart';
import 'package:compass_go_project/widgets/icon_box.dart';
import 'package:compass_go_project/widgets/count_box.dart';
import 'package:compass_go_project/widgets/finish_button.dart';

class PrintingDetailPage extends StatelessWidget {
  const PrintingDetailPage({super.key});

  String _format(Duration d) {
    final minutes = d.inMinutes;
    final seconds = d.inSeconds % 60;

    return "${minutes.toString().padLeft(2, '0')}:"
        "${seconds.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final job = appState.activePrintJob;

    if (job == null) {
      return Scaffold(body: Center(child: Text("No active print job")));
    }

    final item = appState.getItem(job.itemId);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // TOP
            HeaderBar(title: item.name),

            // MIDDLE (CENTERED AREA)
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 350),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ItemIconBox(icon: IconRegistry.resolve(item.iconPath)),

                      const SizedBox(height: 20),

                      ItemCountBox(
                        value: job.isCompleted
                            ? "Finished"
                            : _format(appState.remainingPrintTime),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // BOTTOM
            FinishButton(),
          ],
        ),
      ),
    );
  }
}
