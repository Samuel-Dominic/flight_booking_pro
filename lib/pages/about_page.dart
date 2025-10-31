import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Stack(
      children: [
        // 🖼️ Background image
        Positioned.fill(
          child: Image.asset(
            'assets/images/flight4.jpg',
            fit: BoxFit.cover,
          ),
        ),

        // 🌫️ Overlay for readability
        Positioned.fill(
          child: Container(color: Colors.black.withOpacity(0.4)),
        ),

        // 📄 Main Content
        Center(
          child: Card(
            color: Colors.white.withOpacity(0.85),
            elevation: 10,
            margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 60),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 🖼️ App Icon (Your Custom One)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/images/app_icon.png', // ✅ your logo image
                      height: 90,
                      width: 90,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // ✈️ App Name
                  Text(
                    'SkyBook – Flight Booking',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                      letterSpacing: 1.1,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  // 🔢 Version Info
                  Text(
                    'Version 1.0.0',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.black54,
                      fontSize: 14,
                    ),
                  ),

                  const Divider(height: 25, thickness: 1, color: Colors.grey),

                  // 👨‍💻 Developer Info
                  Text(
                    'Developed by\nSamuel Dominic 👨‍💻',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // 💬 Footer Message
                  Text(
                    'Built with Flutter ❤️\nHave a safe journey!',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.black54,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
