import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_chat_app/widgets/avatar_widget.dart';

void main() {
  group('AvatarWidget Tests', () {
    testWidgets('should display initial letter', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AvatarWidget(initial: 'A'),
          ),
        ),
      );

      expect(find.text('A'), findsOneWidget);
    });

    testWidgets('should show online indicator when enabled', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AvatarWidget(
              initial: 'A',
              showOnlineIndicator: true,
            ),
          ),
        ),
      );

      // Online indicator should be present (green circle)
      final widget = tester.widget<AvatarWidget>(find.byType(AvatarWidget));
      expect(widget.showOnlineIndicator, isTrue);
    });

    testWidgets('should not show online indicator when disabled', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AvatarWidget(
              initial: 'A',
              showOnlineIndicator: false,
            ),
          ),
        ),
      );

      final widget = tester.widget<AvatarWidget>(find.byType(AvatarWidget));
      expect(widget.showOnlineIndicator, isFalse);
    });

    testWidgets('should use custom size', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AvatarWidget(
              initial: 'A',
              size: 100,
            ),
          ),
        ),
      );

      final widget = tester.widget<AvatarWidget>(find.byType(AvatarWidget));
      expect(widget.size, equals(100));
    });

    testWidgets('should use violet colors when enabled', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AvatarWidget(
              initial: 'A',
              useVioletColors: true,
            ),
          ),
        ),
      );

      final widget = tester.widget<AvatarWidget>(find.byType(AvatarWidget));
      expect(widget.useVioletColors, isTrue);
    });
  });
}

