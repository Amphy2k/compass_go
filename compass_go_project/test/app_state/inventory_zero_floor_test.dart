import 'package:flutter_test/flutter_test.dart';
import 'app_state_test_setup.dart';

void main() {
  testWidgets('Inventory: count never goes below zero', (tester) async {
    final appState = createTestAppState();

    const itemId = 'test_resource_1';

    appState.addItem(itemId, 2);
    appState.removeItem(itemId, 10);

    expect(appState.getItemCount(itemId), 0);
  });
}
