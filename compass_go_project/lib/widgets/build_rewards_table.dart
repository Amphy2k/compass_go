import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:compass_go_project/app_state.dart';

class BuildRewardsTable extends StatelessWidget {
  final List<Map<String, dynamic>> rewards;

  const BuildRewardsTable({super.key, required this.rewards});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context, listen: false);

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: DataTable(
            columnSpacing: 32,
            headingRowHeight: 40,
            dataRowMinHeight: 48,
            columns: const [
              DataColumn(label: Text('Item')),
              DataColumn(label: Text('Amount')),
            ],
            rows: rewards.map<DataRow>((reward) {
              final itemId = reward['id'];
              final amount = reward['amount'] as int;

              final item = appState.getItem(itemId);
              final name = item.name;

              return DataRow(
                cells: [DataCell(Text(name)), DataCell(Text("x$amount"))],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
