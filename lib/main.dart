import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_state.dart';
import 'pages/search_page.dart';
import 'pages/bookings_page.dart';
import 'pages/about_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const FlightApp(),
    ),
  );
}

class FlightApp extends StatelessWidget {
  const FlightApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return MaterialApp(
      title: 'SkyBook - Flight Booking',
      debugShowCheckedModeBanner: false,
      themeMode: appState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.lightBlue,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blueGrey,
        brightness: Brightness.dark,
      ),
      home: const HomeWrapper(),
    );
  }
}

class HomeWrapper extends StatefulWidget {
  const HomeWrapper({super.key});

  @override
  State<HomeWrapper> createState() => _HomeWrapperState();
}

class _HomeWrapperState extends State<HomeWrapper> {
  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    int selectedIndex = appState.currentTabIndex;

    Widget page;
    switch (selectedIndex) {
      case 0:
        page = const SearchPage();
        break;
      case 1:
        page = const BookingsPage();
        break;
      case 2:
        page = const AboutPage();
        break;
      default:
        page = const SearchPage();
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor:
            appState.isDarkMode ? Colors.blueGrey[900] : Colors.lightBlue,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // ✅ App Icon + Title on Left
            Row(
              children: [
                Image.asset(
                  'assets/images/app_icon.png', // Make sure this path matches your image file
                  height: 30,
                ),
                const SizedBox(width: 8),
                const Text(
                  'SkyBook – Flight Booking',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            // 🌗 Theme Switch (Dark/Light)
            Row(
              children: [
                Icon(
                  appState.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  color: Colors.white,
                ),
                Switch(
                  value: appState.isDarkMode,
                  onChanged: (_) => appState.toggleTheme(),
                  activeThumbColor: Colors.white,
                  inactiveThumbColor: Colors.white,
                ),
              ],
            ),
          ],
        ),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: page,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (i) => appState.setCurrentTab(i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.book_online), label: 'Bookings'),
          BottomNavigationBarItem(icon: Icon(Icons.info_outline), label: 'About'),
        ],
      ),
    );
  }
}
