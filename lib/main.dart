import 'package:flutter/material.dart';
import 'pages/motion_tracker.dart';
import 'pages/explorer_tool.dart';
import 'pages/light_meter.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sensors Practice',
      theme: ThemeData(useMaterial3: true),
      home: const HomePage(),
      routes: {
        '/motion': (_) => const MotionTracker(),
        '/explorer': (_) => const ExplorerTool(),
        '/light': (_) => const LightMeter(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    Widget card(String title, String subtitle, String route, IconData icon) {
      return Card(
        child: ListTile(
          leading: Icon(icon, size: 30),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => Navigator.pushNamed(context, route),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('CH20 - Sensors Practice')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            card("Thực hành 1: Motion Tracker", "Lắc máy để đếm (UserAccelerometer)", "/motion", Icons.vibration),
            card("Thực hành 2: GPS + La bàn", "Lấy tọa độ + hướng (Geolocator + Magnetometer)", "/explorer", Icons.explore),
            card("Thực hành 3: Light Meter", "Đo ánh sáng (Lux)", "/light", Icons.lightbulb),
          ],
        ),
      ),
    );
  }
}
