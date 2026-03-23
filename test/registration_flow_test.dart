import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_hero/main.dart';
import 'package:home_hero/screens/signup_screen.dart';
import 'package:home_hero/screens/login_screen.dart';
import 'package:home_hero/screens/main_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:io';

class MockHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback = (cert, host, port) => true;
  }
}

void main() {
  setUpAll(() {
    HttpOverrides.global = MockHttpOverrides();
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('Registration Flow Test', (WidgetTester tester) async {
    await tester.pumpWidget(const HomeHeroApp());
    await tester.pumpAndSettle();

    // 1. Verify we are on WelcomeScreen
    expect(find.text('Register as User'), findsOneWidget);

    // 2. Tap "Register as User"
    await tester.tap(find.widgetWithText(ElevatedButton, 'Register as User'));
    await tester.pumpAndSettle();

    // 3. Verify we are on SignUpScreen
    expect(find.byType(SignUpScreen), findsOneWidget);

    // 4. Fill in the form
    final nameField = find.ancestor(
      of: find.byIcon(Icons.person_outline),
      matching: find.byType(TextFormField),
    );
    final emailField = find.ancestor(
      of: find.byIcon(Icons.email_outlined),
      matching: find.byType(TextFormField),
    );
    final passwordField = find.ancestor(
      of: find.byIcon(Icons.lock_outline),
      matching: find.byType(TextFormField),
    );

    await tester.enterText(nameField, 'Test User');
    await tester.enterText(emailField, 'test@example.com');
    await tester.enterText(passwordField, 'password123');
    await tester.pumpAndSettle();

    // 5. Tap "Create Account"
    final createAccountButton = find.descendant(
      of: find.byType(SignUpScreen),
      matching: find.widgetWithText(ElevatedButton, 'Create Account'),
    );
    
    await tester.ensureVisible(createAccountButton);
    await tester.tap(createAccountButton);
    await tester.pump(const Duration(seconds: 1)); // Increase pump time for navigation
    await tester.pumpAndSettle(); // Settle transition

    // 6. Verify we are on MainScreen
    expect(find.byType(MainScreen), findsOneWidget);
  });

  testWidgets('SignUp to Login Navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const HomeHeroApp());
    await tester.pumpAndSettle();
    
    await tester.tap(find.widgetWithText(ElevatedButton, 'Register as User'));
    await tester.pumpAndSettle();

    // Tap "Sign In" link on SignUpScreen
    final signInLink = find.descendant(
      of: find.byType(SignUpScreen),
      matching: find.widgetWithText(TextButton, 'Sign In'),
    );
    
    await tester.ensureVisible(signInLink);
    await tester.tap(signInLink);
    await tester.pumpAndSettle();

    // Verify we are on LoginScreen
    expect(find.byType(LoginScreen), findsOneWidget);
  });
}
