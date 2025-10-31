import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/flight_option.dart';
import '../providers/app_state.dart';

class SeatSelectionSheet extends StatefulWidget {
  final FlightOption option;
  const SeatSelectionSheet({super.key, required this.option});

  @override
  State<SeatSelectionSheet> createState() => _SeatSelectionSheetState();
}

class _SeatSelectionSheetState extends State<SeatSelectionSheet>
    with SingleTickerProviderStateMixin {
  final Set<int> selectedSeats = {};
  late AnimationController _controller;
  bool isBookingDone = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
      lowerBound: 0.95,
      upperBound: 1.05,
    );
  }

  @override
  void dispose() {
    if (_controller.isAnimating) _controller.stop();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.read<AppState>();
    final theme = Theme.of(context);

    int totalSeats = 36;
    int windowSeatsExtra = 500;
    int basePrice = widget.option.basePrice;

    double baseTotal = (selectedSeats.length * basePrice).toDouble();
    double windowCharge = (selectedSeats
            .where((index) => index % 6 == 0 || index % 6 == 5)
            .length *
        windowSeatsExtra)
        .toDouble();
    double totalPrice = baseTotal + windowCharge;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // 🖼️ Background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/flight3.jpg',
              fit: BoxFit.cover,
            ),
          ),

          // 🌫️ Glass blur overlay
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(color: Colors.black.withOpacity(0.4)),
            ),
          ),

          // 🧩 Main UI
          Column(
            children: [
              const SizedBox(height: 50),
              Text(
                isBookingDone ? 'Booking Confirmed 🎉' : 'Select Your Seats',
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${widget.option.from} → ${widget.option.to}',
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 25),

              if (!isBookingDone) ...[
                // 🎨 Legend
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _legendBox(Colors.white.withOpacity(0.85), 'Normal Seat'),
                      _legendBox(
                          Colors.orangeAccent.withOpacity(0.8), 'Window Seat'),
                      _legendBox(Colors.lightBlueAccent, 'Selected'),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // 💺 Seat Grid
                Expanded(
                  child: Center(
                    child: AspectRatio(
                      aspectRatio: 0.75,
                      child: GridView.builder(
                        physics: const BouncingScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 6,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: totalSeats,
                        itemBuilder: (context, index) {
                          bool isWindow = index % 6 == 0 || index % 6 == 5;
                          bool isSelected = selectedSeats.contains(index);

                          return ScaleTransition(
                            scale: Tween<double>(begin: 1, end: 1.05)
                                .animate(CurvedAnimation(
                              parent: _controller,
                              curve: Curves.easeInOut,
                            )),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (isSelected) {
                                    selectedSeats.remove(index);
                                  } else {
                                    selectedSeats.add(index);
                                    _controller.forward(from: 0.9);
                                  }
                                });
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: isSelected
                                      ? Colors.lightBlueAccent.withOpacity(0.9)
                                      : isWindow
                                          ? Colors.orangeAccent.withOpacity(0.8)
                                          : Colors.white.withOpacity(0.85),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.4),
                                    width: 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.25),
                                      blurRadius: 5,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    isWindow ? 'W' : 'S',
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black87,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ] else ...[
                const Spacer(),
                const Icon(Icons.check_circle,
                    color: Colors.greenAccent, size: 80),
                const SizedBox(height: 20),
                const Text(
                  'Your flight has been successfully booked!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 30),

                // 🔘 Action Buttons (Back to Search / View Bookings)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        appState.setCurrentTab(0);
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent.withOpacity(0.9),
                      ),
                      icon: const Icon(Icons.search),
                      label: const Text('Back to Search'),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        appState.setCurrentTab(1);
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal.withOpacity(0.9),
                      ),
                      icon: const Icon(Icons.book_online),
                      label: const Text('View Bookings'),
                    ),
                  ],
                ),
                const Spacer(),
              ],

              // 🧾 Price Summary (only if booking not done)
              if (!isBookingDone)
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                    border: Border.all(color: Colors.white24),
                  ),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 25, vertical: 15),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Selected Seats: ${selectedSeats.length}',
                        style:
                            const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Base Fare: ₹${baseTotal.toStringAsFixed(0)}',
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 14),
                      ),
                      Text(
                        'Window Charge: ₹${windowCharge.toStringAsFixed(0)}',
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 14),
                      ),
                      const Divider(color: Colors.white38),
                      Text(
                        'Total Price: ₹${totalPrice.toStringAsFixed(0)}',
                        style: const TextStyle(
                          color: Colors.lightGreenAccent,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // ✅ Confirm Booking Button
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Colors.lightBlueAccent.withOpacity(0.85),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.check_circle_outline),
                        label: const Text('Confirm Booking'),
                        onPressed: selectedSeats.isEmpty
                            ? null
                            : () {
                                appState.bookFlight(widget.option,
                                    selectedSeats.toList());
                                setState(() {
                                  isBookingDone = true;
                                });
                              },
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        '* Window seats ₹500 extra',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _legendBox(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.white38),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }
}
