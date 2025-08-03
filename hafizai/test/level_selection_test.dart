import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hafizai/presentation/screens/level_selection/level_selection_screen.dart';

void main() {
  group('LevelSelectionScreen Tests', () {
    testWidgets('should display all 10 levels in grid', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const LevelSelectionScreen(),
        ),
      );

      // Wait for animations to complete
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Check if all 10 levels are displayed
      for (int i = 1; i <= 10; i++) {
        expect(find.text('$i'), findsOneWidget);
      }
    });

    testWidgets('should show only level 1 as unlocked', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const LevelSelectionScreen(),
        ),
      );

      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Level 1 should be unlocked (play icon or SVG)
      expect(find.byIcon(Icons.lock), findsNWidgets(9));
      
      // Check that level 1 is unlocked by looking for play icon or SVG
      expect(find.text('1'), findsOneWidget);
      
      // Check that all levels are displayed
      for (int i = 1; i <= 10; i++) {
        expect(find.text('$i'), findsOneWidget);
      }
    });

    testWidgets('should navigate to game screen when level 1 is tapped', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const LevelSelectionScreen(),
          routes: {
            '/game': (context) => const Scaffold(body: Text('Game Screen')),
          },
        ),
      );

      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Tap on level 1
      await tester.tap(find.text('1'));
      await tester.pumpAndSettle();

      // Should navigate to game screen
      expect(find.text('Game Screen'), findsOneWidget);
    });

    testWidgets('should not navigate when locked level is tapped', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const LevelSelectionScreen(),
          routes: {
            '/game': (context) => const Scaffold(body: Text('Game Screen')),
          },
        ),
      );

      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Tap on locked level 2
      await tester.tap(find.text('2'));
      await tester.pumpAndSettle();

      // Should not navigate to game screen
      expect(find.text('Game Screen'), findsNothing);
    });

    testWidgets('should display correct progress text', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const LevelSelectionScreen(),
        ),
      );

      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Should show progress as 1/10
      expect(find.text('İlerleme: 1/10'), findsOneWidget);
    });

    testWidgets('should display correct title', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const LevelSelectionScreen(),
        ),
      );

      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.text('Seviye Seçimi'), findsOneWidget);
    });

    testWidgets('should handle back button tap', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const LevelSelectionScreen(),
        ),
      );

      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Tap back button (SVG icon)
      await tester.tap(find.byType(GestureDetector).first);
      await tester.pumpAndSettle();

      // Should pop the screen
      expect(find.text('Seviye Seçimi'), findsNothing);
    });

    testWidgets('should not overflow on small screens', (WidgetTester tester) async {
      // Set a small screen size
      tester.binding.window.physicalSizeTestValue = const Size(320, 480);
      tester.binding.window.devicePixelRatioTestValue = 1.0;

      await tester.pumpWidget(
        MaterialApp(
          home: const LevelSelectionScreen(),
        ),
      );

      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Should not throw overflow exception
      expect(tester.takeException(), isNull);

      // Reset screen size
      tester.binding.window.clearPhysicalSizeTestValue();
      tester.binding.window.clearDevicePixelRatioTestValue();
    });

    testWidgets('should handle different screen orientations', (WidgetTester tester) async {
      // Test landscape orientation
      tester.binding.window.physicalSizeTestValue = const Size(800, 400);
      tester.binding.window.devicePixelRatioTestValue = 1.0;

      await tester.pumpWidget(
        MaterialApp(
          home: const LevelSelectionScreen(),
        ),
      );

      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Should not throw overflow exception
      expect(tester.takeException(), isNull);

      // Reset screen size
      tester.binding.window.clearPhysicalSizeTestValue();
      tester.binding.window.clearDevicePixelRatioTestValue();
    });
  });
} 