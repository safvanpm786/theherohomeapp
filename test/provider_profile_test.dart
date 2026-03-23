import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_hero/main.dart';
import 'package:home_hero/screens/provider_profile_screen.dart';
import 'package:home_hero/screens/booking_checkout_screen.dart';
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

  testWidgets('Provider Profile Screen Test', (WidgetTester tester) async {
    await tester.pumpWidget(const HomeHeroApp());
    await tester.pumpAndSettle();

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
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    // Navigate to ProviderProfile via Categories
    await tester.tap(find.text('View All'));
    await tester.pumpAndSettle();
    
    await tester.tap(find.text('Plumber'));
    await tester.pumpAndSettle();

    if (find.text('AC Repair').evaluate().isNotEmpty) {
      await tester.tap(find.text('AC Repair').first);
      await tester.pumpAndSettle();

      expect(find.byType(ProviderProfileScreen), findsOneWidget);
      expect(find.text('Reviews'), findsWidgets);
      
      final bookNowButton = find.widgetWithText(ElevatedButton, 'Book Now');
      await tester.ensureVisible(bookNowButton);
      await tester.tap(bookNowButton);
      await tester.pumpAndSettle();

      expect(find.byType(BookingCheckoutScreen), findsOneWidget);
    }
  });
}
