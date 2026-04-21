import 'package:flutter_test/flutter_test.dart';
import 'app_state_test_setup.dart';

void main() {
  testWidgets('Inventory: removing items reduces count correctly', (
    tester,
  ) async {
    final appState = createTestAppState();

    const itemId = 'test_resource_1';

    appState.addItem(itemId, 10);
    appState.removeItem(itemId, 4);

    expect(appState.getItemCount(itemId), 6);
  });
}
