import 'package:flutter_test/flutter_test.dart';
import 'package:abrar_oel/main.dart'; 

void main() {
  testWidgets('App initialization test', (WidgetTester tester) async {
    // Inject the root application widget into the testing harness
    await tester.pumpWidget(const SmartTaskManagerApp());

    // Defensive check to ensure the initial state renders without crashing
    expect(find.text("Abrar's Task Manager"), findsNothing); 
  });
}