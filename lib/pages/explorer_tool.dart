import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:geolocator/geolocator.dart';

class ExplorerTool extends StatefulWidget {
  const ExplorerTool({super.key});

  @override
  State<ExplorerTool> createState() => _ExplorerToolState();
}

class _ExplorerToolState extends State<ExplorerTool> {
  String _locationMessage = "Đang lấy vị trí...";
  double _headingRad = 0.0;
  StreamSubscription<MagnetometerEvent>? _magSub;

  @override
  void initState() {
    super.initState();
    _determinePosition();

    _magSub = magnetometerEventStream().listen((event) {
      // Góc hướng bắc (radian)
      final heading = atan2(event.y, event.x);
      setState(() => _headingRad = heading);
    });
  }

  Future<void> _determinePosition() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() => _locationMessage = "Hãy bật GPS (Location Service)!");
      return;
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() => _locationMessage = "Quyền vị trí bị từ chối.");
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() => _locationMessage = "Quyền vị trí bị chặn vĩnh viễn.\nVào Cài đặt để bật lại.");
      return;
    }

    final position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);

    setState(() {
      _locationMessage =
          "Vĩ độ (Lat): ${position.latitude}\n"
          "Kinh độ (Long): ${position.longitude}\n"
          "Độ cao (Alt): ${position.altitude.toStringAsFixed(1)}m";
    });
  }

  @override
  void dispose() {
    _magSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double headingDeg = _headingRad * 180 / pi;
    if (headingDeg < 0) headingDeg += 360;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Explorer Tool"),
        backgroundColor: Colors.grey[900],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            color: Colors.blueGrey[900],
            child: Text(
              _locationMessage,
              style: const TextStyle(color: Colors.greenAccent, fontSize: 16, fontFamily: 'monospace'),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "${headingDeg.toStringAsFixed(0)}°",
                    style: const TextStyle(color: Colors.white, fontSize: 52, fontWeight: FontWeight.bold),
                  ),
                  const Text("HƯỚNG (TỪ KẾ)", style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 30),
                  Transform.rotate(
                    angle: -_headingRad,
                    child: const Icon(Icons.navigation, size: 150, color: Colors.redAccent),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Tip: Tránh đứng gần sắt thép/nam châm (dễ nhiễu).",
                    style: TextStyle(color: Colors.white54),
                    textAlign: TextAlign.center,
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
