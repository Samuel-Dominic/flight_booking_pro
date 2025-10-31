class Booking {
  final String id;
  final String flightNumber;
  final String provider;
  final String from;
  final String to;
  final DateTime date;
  final List<int> seats; // list of selected seat indices
  final int totalPrice;
  final int basePrice;

  Booking({
    required this.id,
    required this.flightNumber,
    required this.provider,
    required this.from,
    required this.to,
    required this.date,
    required this.seats,
    required this.totalPrice,
    required this.basePrice,
  });
}
