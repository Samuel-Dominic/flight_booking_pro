import 'package:flutter/material.dart';
import '../models/flight_option.dart';
import '../models/booking.dart';
import 'dart:math';

class AppState extends ChangeNotifier {
  // Cities and Providers
  final List<String> cities = [
    'Mumbai', 'Delhi', 'Bangalore', 'Chennai', 'Kolkata',
    'Hyderabad', 'Pune', 'Jaipur', 'Ahmedabad', 'Lucknow',
    'Goa', 'Cochin', 'Surat', 'Indore', 'Bhopal',
    'Chandigarh', 'Visakhapatnam', 'Nagpur', 'Patna', 'Ranchi'
  ];

  final List<String> providers = [
    'IndiGo', 'Air India', 'SpiceJet', 'Akasa Air'
  ];

  String? from;
  String? to;
  DateTime? date;

  List<FlightOption> searchResults = [];
  List<Booking> bookings = [];

  // 🔹 Track current tab (0 = Search, 1 = Bookings, 2 = About)
  int currentTabIndex = 0;
  void setCurrentTab(int index) {
    currentTabIndex = index;
    notifyListeners();
  }

  // 🌗 Dark / Light Theme Mode
  bool isDarkMode = false;
  void toggleTheme() {
    isDarkMode = !isDarkMode;
    notifyListeners();
  }

  void setFrom(String? city) {
    from = city;
    notifyListeners();
  }

  void setTo(String? city) {
    to = city;
    notifyListeners();
  }

  void setDate(DateTime? d) {
    date = d;
    notifyListeners();
  }

  // Generate random flight data
  void searchFlights({String? specificProvider}) {
    if (from == null || to == null || date == null) return;

    searchResults.clear();
    final random = Random();
    for (int i = 0; i < 5; i++) {
      final provider = specificProvider ??
          providers[random.nextInt(providers.length)];
      final basePrice = 7000 + random.nextInt(3000);
      searchResults.add(
        FlightOption(
          flightNumber: 'FL-${random.nextInt(900) + 100}',
          provider: provider,
          from: from!,
          to: to!,
          date: date!,
          basePrice: basePrice,
          departHour: random.nextInt(24),
          durationHours: random.nextInt(10) + 1,
          seatMap: List.generate(36, (_) => random.nextBool()),
        ),
      );
    }
    notifyListeners();
  }

  void bookFlight(FlightOption option, List<int> seats) {
    bookings.add(
      Booking(
        id: 'BK-${DateTime.now().millisecondsSinceEpoch}',
        flightNumber: option.flightNumber,
        provider: option.provider,
        from: option.from,
        to: option.to,
        date: option.date,
        seats: seats,
        totalPrice: seats.length * option.basePrice,
        basePrice: option.basePrice,
      ),
    );
    notifyListeners();
  }

  void cancelBooking(Booking booking) {
    bookings.remove(booking);
    notifyListeners();
  }
}
