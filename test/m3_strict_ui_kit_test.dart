import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3_strict_ui_kit/m3_strict_ui_kit.dart';

void main() {
  group('StrictText Widget Tests', () {
    testWidgets('StrictText defaults to single line with ellipsis', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: StrictText('Hello, this is a very long text to test ellipsis behavior.'),
          ),
        ),
      );

      final textFinder = find.byType(Text);
      expect(textFinder, findsOneWidget);

      final Text textWidget = tester.widget<Text>(textFinder);
      expect(textWidget.maxLines, equals(1));
      expect(textWidget.overflow, equals(TextOverflow.ellipsis));
    });
  });

  group('StrictRow & StrictColumn Widget Tests', () {
    testWidgets('StrictRow automatically wraps Text children in Flexible', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: StrictRow(
              children: [
                Icon(Icons.star),
                Text('Test Row Text'),
              ],
            ),
          ),
        ),
      );

      final flexibleFinder = find.byType(Flexible);
      expect(flexibleFinder, findsOneWidget);

      final Flexible flexible = tester.widget<Flexible>(flexibleFinder);
      expect(flexible.child, isA<Text>());
    });

    testWidgets('StrictColumn does not throw exceptions inside vertical scroll views (unbounded height)', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: StrictColumn(
                children: [
                  Icon(Icons.star),
                  Text('Test Column Text'),
                ],
              ),
            ),
          ),
        ),
      );

      expect(find.text('Test Column Text'), findsOneWidget);
    });
  });

  group('StrictCard & StrictListTile Widget Tests', () {
    testWidgets('StrictCard builds successfully with title, subtitle and body', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: StrictCard(
              title: Text('Card Title'),
              subtitle: Text('Card Subtitle'),
              body: Text('Card Body'),
            ),
          ),
        ),
      );

      expect(find.text('Card Title'), findsOneWidget);
      expect(find.text('Card Subtitle'), findsOneWidget);
      expect(find.text('Card Body'), findsOneWidget);
    });

    testWidgets('StrictListTile builds successfully with leading, title, subtitle and trailing', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: StrictListTile(
              leading: Icon(Icons.info),
              title: Text('List Tile Title'),
              subtitle: Text('List Tile Subtitle'),
              trailing: Icon(Icons.arrow_forward),
            ),
          ),
        ),
      );

      expect(find.text('List Tile Title'), findsOneWidget);
      expect(find.text('List Tile Subtitle'), findsOneWidget);
      expect(find.byIcon(Icons.info), findsOneWidget);
      expect(find.byIcon(Icons.arrow_forward), findsOneWidget);
    });
  });

  group('StrictButton Widget Tests', () {
    testWidgets('StrictButton builds successfully and responds to tap', (WidgetTester tester) async {
      bool pressed = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StrictButton.filled(
              label: const Text('Tap Me'),
              onPressed: () {
                pressed = true;
              },
            ),
          ),
        ),
      );

      final buttonFinder = find.byType(StrictButton);
      expect(buttonFinder, findsOneWidget);

      await tester.tap(buttonFinder);
      await tester.pump();

      expect(pressed, isTrue);
    });
  });
}
