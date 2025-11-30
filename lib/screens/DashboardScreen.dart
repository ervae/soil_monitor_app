import 'package:flutter/material.dart';
import '../models/Sensor.dart';
import '../services/sensor_service.dart';
import '../widgets/sensor_card.dart';
import 'GraphScreen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final SensorService service = SensorService();
  List<Sensor> sensors = [];

  @override
  void initState() {
    super.initState();

    sensors = service.sensors;

    service.startUpdating((updated) {
      setState(() {
        sensors = updated;
      });
    });
  }

  @override
  void dispose() {
    service.stopUpdating();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Toprak Sensör Dashboard")),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
        ),
        itemCount: sensors.length,
        itemBuilder: (context, index) {
          return SensorCard(
            sensor: sensors[index],
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      GraphScreen(sensor: sensors[index], service: service),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
