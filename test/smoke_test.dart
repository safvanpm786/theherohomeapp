import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_hero/main.dart';
import 'package:home_hero/screens/signup_screen.dart';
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

  testWidgets('Smoke Test - Complete Registration Flow', (WidgetTester tester) async {
    await tester.pumpWidget(const HomeHeroApp());
    await tester.pumpAndSettle();
    
    expect(find.text('HomeHero'), findsOneWidget);
    expect(find.text('Register as User'), findsOneWidget);

    // 1. Tap "Register as User"
    await tester.tap(find.widgetWithText(ElevatedButton, 'Register as User'));
    await tester.pumpAndSettle();

    // 2. Verify we are on SignUpScreen
    expect(find.byType(SignUpScreen), findsOneWidget);

    // 3. Fill in the form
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

    // 4. Tap "Create Account"
    final createAccountButton = find.descendant(
      of: find.byType(SignUpScreen),
      matching: find.widgetWithText(ElevatedButton, 'Create Account'),
    );
    await tester.ensureVisible(createAccountButton);
    await tester.ensureVisible(createAccountButton);
    await tester.tap(createAccountButton);
    await tester.pump(const Duration(seconds: 1)); // Increase pump time
    await tester.pumpAndSettle();

    // Navigate to ProviderProfile via Categories
    await tester.tap(find.text('View All'));
    await tester.pumpAndSettle();
    
    await tester.tap(find.text('Plumber'));
    await tester.pumpAndSettle();

    // 5. Verify we have navigated away from SignUpScreen
    expect(find.byType(SignUpScreen), findsNothing);
  });
}
