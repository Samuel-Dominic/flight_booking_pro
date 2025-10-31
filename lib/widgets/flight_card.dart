import 'package:flutter/material.dart';
import '../models/flight_option.dart';
import '../pages/seat_selection.dart';

class FlightCard extends StatelessWidget {
  final FlightOption option;
  const FlightCard({super.key, required this.option});

  @override
  Widget build(BuildContext context) {
    final availableSeats = option.seatMap.where((s) => s).length;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🛫 Airline and Flight Info
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.lightBlue[50],
                  child: Text(
                    option.provider[0],
                    style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '${option.provider} • ${option.flightNumber}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                Text(
                  '₹${option.basePrice}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Route and timing
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${option.from} → ${option.to}',
                  style: const TextStyle(fontSize: 15),
                ),
                Text(
                  '${option.departHour}:00  |  ${option.durationHours}h',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              'Available Seats: $availableSeats',
              style: const TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 12),

            // 🎟️ Buttons
            Row(
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.event_seat, size: 18),
                  label: const Text('Book'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: availableSeats == 0
                      ? null
                      : () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                            ),
                            builder: (_) => SeatSelectionSheet(option: option),
                          );
                        },
                ),
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  icon: const Icon(Icons.info_outline, size: 18),
                  label: const Text('Details'),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text('${option.provider} • ${option.flightNumber}'),
                        content: Text(
                          'Route: ${option.from} → ${option.to}\n'
                          'Date: ${option.date.day}-${option.date.month}-${option.date.year}\n'
                          'Duration: ${option.durationHours} hours\n'
                          'Price per seat: ₹${option.basePrice}',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
