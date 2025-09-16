import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:location/location.dart' as loc;

void main() {
  runApp(const SpeedApp());
}

class SpeedApp extends StatefulWidget {
  const SpeedApp({super.key});

  @override
  State<SpeedApp> createState() => _SpeedAppState();
}

class _SpeedAppState extends State<SpeedApp> {
  double _gpsSpeed = 0.0;     // Raw GPS speed (Geolocator)
  double _fusedSpeed = 0.0;   // Fused Location speed (Google FLP)
  StreamSubscription<Position>? _geoSub;
  StreamSubscription<loc.LocationData>? _locSub;
  final loc.Location _location = loc.Location();

  Future<void> _startTracking() async {
    // Check Geolocator permissions
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Location permission denied")),
        );
        return;
      }
    }

    // Check Location (FLP) permissions
    bool serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
      if (!serviceEnabled) return;
    }
    var locPermission = await _location.hasPermission();
    if (locPermission == loc.PermissionStatus.denied) {
      locPermission = await _location.requestPermission();
      if (locPermission != loc.PermissionStatus.granted) return;
    }

    // Start Geolocator stream (raw GPS speed)
    _geoSub = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 0,
      ),
    ).listen((pos) {
      setState(() {
        _gpsSpeed = pos.speed * 3.6; // m/s → km/h
      });
    });

    // Start Location stream (Fused speed)
    _locSub = _location.onLocationChanged.listen((event) {
      setState(() {
        _fusedSpeed = (event.speed ?? 0) * 3.6; // m/s → km/h
      });
    });
  }

  @override
  void dispose() {
    _geoSub?.cancel();
    _locSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Speedometer App")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Raw GPS Speed (Geolocator): ${_gpsSpeed.toStringAsFixed(2)} km/h",
                  style: const TextStyle(fontSize: 18)),
              const SizedBox(height: 20),
              Text("Fused Location Speed (Google FLP): ${_fusedSpeed.toStringAsFixed(2)} km/h",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _startTracking,
                child: const Text("Start Tracking"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
