import 'package:flutter_test/flutter_test.dart';

import 'package:compass_go_project/app_state.dart';

AppState createTestAppState() {
  final appState = AppState();

  // IMPORTANT:
  // Ensure this constructor does NOT auto-load live Hive data
  // or persistent device state during tests.

  return appState;
}

void setUpAppStateTest(void Function(AppState appState) testBody) {
  testWidgets('AppState test', (WidgetTester tester) async {
    final appState = createTestAppState();
    testBody(appState);
  });
}
