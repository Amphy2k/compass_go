import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:compass_go_project/app_state.dart';
import 'package:compass_go_project/utils/icon_registry.dart';

class CollectionItemBox extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback? onTap;

  const CollectionItemBox({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context, listen: false);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white, // 🔥 white background
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black12),
        ),
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            /// 🔢 Amount (TOP RIGHT)
            Align(
              alignment: Alignment.center,
              child: Text(
                "${item['amount']}",
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 20, // 🔥 bigger
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            /// 🎨 Icon (CENTER)
            Expanded(
              child: Center(
                child: Icon(
                  IconRegistry.resolve(appState.getItem(item['id']).iconPath),
                  size: 80,
                  color: Colors.black,
                ),
              ),
            ),

            /// 🏷 Name (BOTTOM)
            Text(
              item['name'],
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16, // 🔥 larger text
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              softWrap: true, // 🔥 allow wrapping
              overflow: TextOverflow.visible, // 🔥 no ellipsis
            ),
          ],
        ),
      ),
    );
  }
}
