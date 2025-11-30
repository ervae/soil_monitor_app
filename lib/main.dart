import 'package:flutter/material.dart';
import 'screens/DashboardScreen.dart';

void main() {
  runApp(const SoilMonitorApp());
}

class SoilMonitorApp extends StatelessWidget {
  const SoilMonitorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Soil Monitor',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const DashboardScreen(),
    );
  }
}
