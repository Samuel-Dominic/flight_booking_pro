import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import '../pages/seat_selection.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final theme = Theme.of(context);

    return Stack(
      children: [
        // 🖼️ Background image
        Positioned.fill(
          child: Image.asset(
            'assets/images/flight1.jpg',
            fit: BoxFit.cover,
          ),
        ),

        // 🌫️ Slight dark overlay
        Positioned.fill(
          child: Container(
            color: Colors.black.withOpacity(0.4),
          ),
        ),

        // 🔍 Main Content
        SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Text(
                "Search Flights",
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),

              // 🏙️ From Dropdown
              DropdownButtonFormField<String>(
                decoration: _inputDecoration("From"),
                initialValue: appState.from,
                items: appState.cities
                    .map((city) => DropdownMenuItem(
                          value: city,
                          child: Text(city),
                        ))
                    .toList(),
                onChanged: appState.setFrom,
              ),
              const SizedBox(height: 12),

              // 🏙️ To Dropdown
              DropdownButtonFormField<String>(
                decoration: _inputDecoration("To"),
                initialValue: appState.to,
                items: appState.cities
                    .map((city) => DropdownMenuItem(
                          value: city,
                          child: Text(city),
                        ))
                    .toList(),
                onChanged: appState.setTo,
              ),
              const SizedBox(height: 12),

              // 📅 Date Picker
              TextFormField(
                readOnly: true,
                decoration: _inputDecoration("Select Date").copyWith(
                  suffixIcon: const Icon(Icons.calendar_today),
                ),
                controller: TextEditingController(
                  text: appState.date == null
                      ? ''
                      : "${appState.date!.day}-${appState.date!.month}-${appState.date!.year}",
                ),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2026),
                    initialDate: appState.date ?? DateTime.now(),
                  );
                  if (picked != null) appState.setDate(picked);
                },
              ),
              const SizedBox(height: 20),

              // 🔍 Search Button
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                ),
                onPressed: () => appState.searchFlights(),
                icon: const Icon(Icons.search, color: Colors.white),
                label: const Text(
                  'Search Flights',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
              const SizedBox(height: 30),

              // ✈️ Results Section
              if (appState.searchResults.isNotEmpty)
                ...appState.searchResults.map((flight) {
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      double horizontalMargin = constraints.maxWidth * 0.15;
                      return Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: horizontalMargin, vertical: 10),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.25),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 1.5,
                                ),
                              ),
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // ✈️ Flight Details
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${flight.provider} ${flight.flightNumber}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${flight.from} → ${flight.to}',
                                        style: const TextStyle(
                                            fontSize: 14, color: Colors.white70),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${flight.date.day}-${flight.date.month}-${flight.date.year}',
                                        style: const TextStyle(
                                            fontSize: 13, color: Colors.white60),
                                      ),
                                    ],
                                  ),

                                  // 💰 Price and Book Button
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(
                                        '₹${flight.basePrice}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                          color: Colors.greenAccent,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.lightBlueAccent
                                              .withOpacity(0.8),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                        ),
                                        onPressed: () {
                                          showModalBottomSheet(
                                            context: context,
                                            isScrollControlled: true,
                                            backgroundColor: Colors.transparent,
                                            builder: (_) =>
                                                SeatSelectionSheet(option: flight),
                                          );
                                        },
                                        child: const Text('Book'),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }),
            ],
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white.withOpacity(0.9),
      labelText: label,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
