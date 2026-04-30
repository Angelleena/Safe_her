import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class NearbyPlacesScreen extends StatelessWidget {
  const NearbyPlacesScreen({super.key});

  Future<void> openMapSearch(String query) async {
    final Uri url = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=$query",
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Widget buildPlaceButton({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
    required Color color,
  }) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          child: Row(
            children: [
              Icon(icon, size: 40, color: color),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nearby Help")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            buildPlaceButton(
              title: "Nearby Police Stations",
              icon: Icons.local_police,
              color: Colors.blue,
              onTap: () => openMapSearch("police station near me"),
            ),
            const SizedBox(height: 20),
            buildPlaceButton(
              title: "Nearby Hospitals",
              icon: Icons.local_hospital,
              color: Colors.red,
              onTap: () => openMapSearch("hospital near me"),
            ),
            const SizedBox(height: 20),
            buildPlaceButton(
              title: "Nearby Pharmacies",
              icon: Icons.local_pharmacy,
              color: Colors.green,
              onTap: () => openMapSearch("pharmacy near me"),
            ),
          ],
        ),
      ),
    );
  }
}
