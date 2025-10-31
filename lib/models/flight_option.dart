class FlightOption {
  final String flightNumber;
  final String provider;
  final String from;
  final String to;
  final DateTime date;
  final int basePrice;
  final int departHour;
  final int durationHours;
  final List<bool> seatMap; // true = available, false = booked

  FlightOption({
    required this.flightNumber,
    required this.provider,
    required this.from,
    required this.to,
    required this.date,
    required this.basePrice,
    required this.departHour,
    required this.durationHours,
    required this.seatMap,
  });
}
