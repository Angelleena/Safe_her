import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'location_service.dart';

class SOSService {
  final LocationService _locationService = LocationService();

  Future<void> sendSOS() async {
    final position = await _locationService.getCurrentLocation();

    final uid = FirebaseAuth.instance.currentUser!.uid;

    final locationLink =
        "https://www.google.com/maps/search/?api=1&query=${position.latitude},${position.longitude}";

    await FirebaseFirestore.instance.collection("alerts").add({
      "uid": uid,
      "latitude": position.latitude,
      "longitude": position.longitude,
      "locationLink": locationLink,
      "timestamp": Timestamp.now(),
      "status": "SOS Triggered",
    });
  }
}
