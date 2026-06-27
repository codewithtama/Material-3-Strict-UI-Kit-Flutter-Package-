import 'package:flutter_test/flutter_test.dart';
import 'package:m3_strict_ui_kit_example/main.dart';

void main() {
  testWidgets('Showcase App Smoke Test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const StrictShowcaseApp());

    // Verify that the title of the showcase app is displayed.
    expect(find.text('Strict UI Kit Showcase'), findsOneWidget);
  });
}
