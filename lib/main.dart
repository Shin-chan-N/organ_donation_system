import 'package:flutter/material.dart';
import 'package:organ_donation_system/screens/welcome_screen.dart'; // Import the welcome screen

void main() {
  runApp(const OrganDonationApp());
}

class OrganDonationApp extends StatelessWidget {
  const OrganDonationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Organ Donation App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const WelcomeScreen(), // Sets the initial screen
      // Define named routes for future navigation
      routes: {
        // We'll define routes to other pages here later
        // '/donors': (context) => const DonorsPage(),
        // '/recipients': (context) => const RecipientsPage(),
        // '/transplants': (context) => const TransplantsPage(),
        // '/login': (context) => const LoginPage(),
      },
    );
  }
}