import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_hero/main.dart';
import 'package:home_hero/screens/booking_checkout_screen.dart';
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

  testWidgets('Home Booking Auto-Assign Flow Test', (WidgetTester tester) async {
    await tester.pumpWidget(const HomeHeroApp());
    await tester.pumpAndSettle();

    // Navigate to Login -> Signup (Skip for dummy test if needed, but let's be thorough)
    await tester.tap(find.widgetWithText(ElevatedButton, 'Register as User'));
    await tester.pumpAndSettle();
    
    // Fill Registration Form
    await tester.enterText(find.ancestor(of: find.byIcon(Icons.person_outline), matching: find.byType(TextFormField)), 'Test User');
    await tester.enterText(find.ancestor(of: find.byIcon(Icons.email_outlined), matching: find.byType(TextFormField)), 'test@example.com');
    await tester.enterText(find.ancestor(of: find.byIcon(Icons.lock_outline), matching: find.byType(TextFormField)), 'password123');
    await tester.pumpAndSettle();
    
    final createAccountButton = find.widgetWithText(ElevatedButton, 'Create Account');
    await tester.ensureVisible(createAccountButton);
    await tester.tap(createAccountButton);
    await tester.pump(const Duration(seconds: 1)); // Increase pump time
    await tester.pumpAndSettle();

    expect(find.byType(MainScreen), findsOneWidget);

    // Test Search Auto-Assign
    final searchField = find.byType(TextField);
    await tester.enterText(searchField, 'Plumber');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();

    expect(find.byType(BookingCheckoutScreen), findsOneWidget);
    expect(find.textContaining('Provided by'), findsOneWidget);
    
    // Go back
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    // Test Category Auto-Assign
    await tester.tap(find.text('Cleaning'));
    await tester.pumpAndSettle();
    expect(find.byType(BookingCheckoutScreen), findsOneWidget);
    expect(find.textContaining('Cleaning'), findsOneWidget);
  });
}
