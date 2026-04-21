import 'package:flutter_test/flutter_test.dart';
import 'app_state_test_setup.dart';

void main() {
  testWidgets('Inventory: add and retrieve item count', (tester) async {
    final appState = createTestAppState();

    const testItemId = 'test_resource_1';

    // ACT
    appState.addItem(testItemId, 5);

    // ASSERT
    expect(appState.getItemCount(testItemId), 5);
  });
}
