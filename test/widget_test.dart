// Flutter widget test for SkyBook - Flight Booking App.
//
// This verifies that the main widget (FlightApp) builds correctly
// and that the "Search Flights" button is present on the screen.

import 'package:flutter_test/flutter_test.dart';
import 'package:flight_booking_pro/main.dart'; // Make sure the path matches your project

void main() {
  testWidgets('SkyBook app loads and shows Search Flights button', (WidgetTester tester) async {
    // Build the app and trigger a frame
    await tester.pumpWidget(const FlightApp());

    // Check if the AppBar title is correct
    expect(find.text('SkyBook - Flight Booking'), findsOneWidget);

    // Check if Search Flights button exists
    expect(find.text('Search Flights'), findsOneWidget);

    // Check if the "From" and "To" dropdown fields exist
    expect(find.text('From'), findsOneWidget);
    expect(find.text('To'), findsOneWidget);

    // Simulate tapping the "Search Flights" button
    await tester.tap(find.text('Search Flights'));
    await tester.pump();

    // Since we didn’t set any selections yet, we expect to see the validation SnackBar
    expect(find.textContaining('Please select From, To, and Date'), findsOneWidget);
  });
}
