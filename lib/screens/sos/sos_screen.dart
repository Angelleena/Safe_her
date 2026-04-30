import 'package:flutter/material.dart';
import '../../core/services/sos_service.dart';

class SOSScreen extends StatelessWidget {
  const SOSScreen({super.key});

  void triggerSOS(BuildContext context) async {
    try {
      await SOSService().sendSOS();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("🚨 SOS Sent Successfully!")),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SOS Alert")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => triggerSOS(context),
          style: ElevatedButton.styleFrom(
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(90),
            backgroundColor: Colors.red,
            elevation: 10,
          ),
          child: const Text(
            "SOS",
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
