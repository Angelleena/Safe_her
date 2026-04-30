import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../sos/voice_sos_screen.dart';
import '../sos/fall_detection_screen.dart';
import '../auth/login_screen.dart';
import '../sos/sos_screen.dart';
import '../contacts/emergency_contacts_screen.dart';
import '../map/nearby_places_screen.dart';
import '../history/alert_history_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  Widget buildCard(
    BuildContext context,
    String title,
    IconData icon,
    Widget screen,
  ) {
    return InkWell(
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [Colors.red.shade400, Colors.red.shade700],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 45, color: Colors.white),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SafeHer Dashboard"),
        actions: [
          IconButton(
            onPressed: () => logout(context),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Stay Safe 💙",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  buildCard(
                    context,
                    "SOS",
                    Icons.warning_amber_rounded,
                    const SOSScreen(),
                  ),
                  buildCard(
                    context,
                    "Voice SOS",
                    Icons.mic,
                    const VoiceSOSScreen(),
                  ),
                  buildCard(
                    context,
                    "Fall Detection",
                    Icons.sensors,
                    const FallDetectionScreen(),
                  ),
                  buildCard(
                    context,
                    "Emergency Contacts",
                    Icons.contacts,
                    const EmergencyContactsScreen(),
                  ),
                  buildCard(
                    context,
                    "Nearby Help",
                    Icons.location_on,
                    const NearbyPlacesScreen(),
                  ),
                  buildCard(
                    context,
                    "Alert History",
                    Icons.history,
                    const AlertHistoryScreen(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
