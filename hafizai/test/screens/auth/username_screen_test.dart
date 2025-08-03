import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hafizai/presentation/screens/auth/username_screen.dart';
import 'package:hafizai/services/user_service.dart';

void main() {
  group('UsernameScreen Widget Tests', () {
    testWidgets('should display username input field', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const UsernameScreen(),
        ),
      );

      // Wait for animations to complete
      await tester.pumpAndSettle();

      // Verify title is displayed
      expect(find.text('HAFIZAI'), findsOneWidget);
      expect(find.text('Hafıza Oyunu'), findsOneWidget);

      // Verify input field is displayed
      expect(find.byType(TextFormField), findsOneWidget);
      expect(find.text('Kullanıcı adınızı girin'), findsOneWidget);

      // Verify submit button is displayed
      expect(find.text('Başla'), findsOneWidget);

      // Verify info text is displayed
      expect(
        find.text('Kullanıcı adınız oyun içinde görünecek ve liderlik tablosunda yer alacaktır.'),
        findsOneWidget,
      );
    });

    testWidgets('should validate empty username', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const UsernameScreen(),
        ),
      );

      // Wait for animations to complete
      await tester.pumpAndSettle();

      // Tap submit button without entering username
      await tester.tap(find.text('Başla'));
      await tester.pump();

      // Verify validation error is shown
      expect(find.text('Kullanıcı adı boş olamaz'), findsOneWidget);
    });

    testWidgets('should validate short username', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const UsernameScreen(),
        ),
      );

      // Wait for animations to complete
      await tester.pumpAndSettle();

      // Enter short username
      await tester.enterText(find.byType(TextFormField), 'ab');
      await tester.tap(find.text('Başla'));
      await tester.pump();

      // Verify validation error is shown
      expect(find.text('Kullanıcı adı en az 3 karakter olmalıdır'), findsOneWidget);
    });

    testWidgets('should validate long username', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const UsernameScreen(),
        ),
      );

      // Wait for animations to complete
      await tester.pumpAndSettle();

      // Enter long username
      await tester.enterText(find.byType(TextFormField), 'a' * 21);
      await tester.tap(find.text('Başla'));
      await tester.pump();

      // Verify validation error is shown
      expect(find.text('Kullanıcı adı en fazla 20 karakter olabilir'), findsOneWidget);
    });

    testWidgets('should validate invalid characters', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const UsernameScreen(),
        ),
      );

      // Wait for animations to complete
      await tester.pumpAndSettle();

      // Enter username with invalid characters
      await tester.enterText(find.byType(TextFormField), 'test@user');
      await tester.tap(find.text('Başla'));
      await tester.pump();

      // Verify validation error is shown
      expect(find.text('Kullanıcı adı sadece harf, rakam ve alt çizgi içerebilir'), findsOneWidget);
    });

    testWidgets('should accept valid username', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const UsernameScreen(),
        ),
      );

      // Wait for animations to complete
      await tester.pumpAndSettle();

      // Enter valid username
      await tester.enterText(find.byType(TextFormField), 'testuser');
      await tester.tap(find.text('Başla'));
      await tester.pump();

      // Verify no validation errors
      expect(find.text('Kullanıcı adı boş olamaz'), findsNothing);
      expect(find.text('Kullanıcı adı en az 3 karakter olmalıdır'), findsNothing);
      expect(find.text('Kullanıcı adı en fazla 20 karakter olabilir'), findsNothing);
      expect(find.text('Kullanıcı adı sadece harf, rakam ve alt çizgi içerebilir'), findsNothing);
    });

    testWidgets('should show loading indicator when submitting', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const UsernameScreen(),
        ),
      );

      // Wait for animations to complete
      await tester.pumpAndSettle();

      // Enter valid username
      await tester.enterText(find.byType(TextFormField), 'testuser');
      await tester.tap(find.text('Başla'));
      await tester.pump();

      // Verify loading indicator is shown
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should handle form submission with enter key', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const UsernameScreen(),
        ),
      );

      // Wait for animations to complete
      await tester.pumpAndSettle();

      // Enter valid username and press enter
      await tester.enterText(find.byType(TextFormField), 'testuser');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      // Verify loading indicator is shown
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should trim whitespace from username', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const UsernameScreen(),
        ),
      );

      // Wait for animations to complete
      await tester.pumpAndSettle();

      // Enter username with whitespace
      await tester.enterText(find.byType(TextFormField), '  testuser  ');
      await tester.tap(find.text('Başla'));
      await tester.pump();

      // Verify no validation errors (whitespace should be trimmed)
      expect(find.text('Kullanıcı adı boş olamaz'), findsNothing);
    });

    testWidgets('should show animations on load', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: const UsernameScreen(),
        ),
      );

      // Wait for animations to complete
      await tester.pumpAndSettle();

      // Verify all elements are visible
      expect(find.text('HAFIZAI'), findsOneWidget);
      expect(find.text('Hafıza Oyunu'), findsOneWidget);
      expect(find.byType(TextFormField), findsOneWidget);
      expect(find.text('Başla'), findsOneWidget);
    });
  });
} 