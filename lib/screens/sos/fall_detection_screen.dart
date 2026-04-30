import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class FallDetectionScreen extends StatefulWidget {
  const FallDetectionScreen({super.key});

  @override
  State<FallDetectionScreen> createState() => _FallDetectionScreenState();
}

class _FallDetectionScreenState extends State<FallDetectionScreen> {
  StreamSubscription? _subscription;
  String status = "Monitoring...";
  double acceleration = 0.0;
  bool fallDetected = false;

  @override
  void initState() {
    super.initState();
    startMonitoring();
  }

  void startMonitoring() {
    _subscription = accelerometerEvents.listen((event) {
      double x = event.x;
      double y = event.y;
      double z = event.z;

      double totalAcceleration = sqrt(x * x + y * y + z * z);

      setState(() {
        acceleration = totalAcceleration;
      });

      if (totalAcceleration > 25) {
        setState(() {
          fallDetected = true;
          status = "⚠️ Possible Fall Detected!";
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("⚠️ Fall detected! Check immediately.")),
        );
      } else {
        setState(() {
          fallDetected = false;
          status = "Monitoring...";
        });
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  Color getStatusColor() {
    return fallDetected ? Colors.red : Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Fall Detection")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              fallDetected ? Icons.warning_amber_rounded : Icons.sensors,
              size: 90,
              color: getStatusColor(),
            ),
            const SizedBox(height: 20),
            Text(
              status,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: getStatusColor(),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Text(
              "Current Acceleration:\n${acceleration.toStringAsFixed(2)} m/s²",
              style: const TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            const Text(
              "Move or shake the phone strongly to simulate a fall.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
