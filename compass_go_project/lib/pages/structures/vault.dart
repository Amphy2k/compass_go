import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:compass_go_project/app_state.dart';
import 'package:compass_go_project/models/waypoint.dart';
import 'package:compass_go_project/utils/vault_colour.dart';
import 'package:compass_go_project/widgets/header_bar.dart';
import 'package:compass_go_project/widgets/slide_to_unlock.dart';
import 'package:compass_go_project/widgets/back_button.dart';
import 'package:compass_go_project/widgets/build_rewards_table.dart';

class VaultPage extends StatefulWidget {
  const VaultPage({super.key});

  @override
  State<VaultPage> createState() => _VaultPageState();
}

class _VaultPageState extends State<VaultPage> {
  bool isUnlocked = false;
  List<Map<String, dynamic>> rewards = [];

  late Waypoint vault;

  Future<void> unlockVault() async {
    final appState = Provider.of<AppState>(context, listen: false);

    final result = appState.openVaultRewards(vault.type, vault.id);

    setState(() {
      rewards = result;
      isUnlocked = true;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)!.settings.arguments;

    if (args is Waypoint) {
      vault = args;
    } else {
      throw Exception('VaultPage requires a Waypoint argument');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// MAIN CONTENT
          Column(
            children: [
              HeaderBar(
                title:
                    "${vault.type[0].toUpperCase()}${vault.type.substring(1)} Vault",
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 150),
                  child: Center(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: isUnlocked
                          ? Center(
                              key: const ValueKey('unlocked'),
                              child: BuildRewardsTable(rewards: rewards),
                            )
                          : Center(
                              key: const ValueKey('locked'),
                              child: Icon(
                                Icons.lock,
                                size: 240,
                                color: getVaultColor(vault.type),
                              ),
                            ),
                    ),
                  ),
                ),
              ),

              if (!isUnlocked)
                Padding(
                  padding: const EdgeInsets.fromLTRB(32, 0, 32, 64),
                  child: SlideToUnlock(onUnlock: unlockVault),
                ),
            ],
          ),

          /// 🔙 BACK BUTTON ONLY AFTER UNLOCK
          if (isUnlocked) const MyBackButton(),
        ],
      ),
    );
  }
}
