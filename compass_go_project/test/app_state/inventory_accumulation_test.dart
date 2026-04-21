import 'package:flutter_test/flutter_test.dart';
import 'app_state_test_setup.dart';

void main() {
  testWidgets('Inventory: item accumulation works correctly', (tester) async {
    final appState = createTestAppState();

    const itemId = 'test_resource_1';

    appState.addItem(itemId, 2);
    appState.addItem(itemId, 3);

    expect(appState.getItemCount(itemId), 5);
  });
}
