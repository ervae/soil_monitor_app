import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../models/Sensor.dart';
import '../services/sensor_service.dart';

class GraphScreen extends StatefulWidget {
  final Sensor sensor;
  final SensorService service;

  const GraphScreen({super.key, required this.sensor, required this.service});

  @override
  State<GraphScreen> createState() => _GraphScreenState();
}

class _GraphScreenState extends State<GraphScreen> {
  List<FlSpot> points = [];
  double index = 0;

  @override
  void initState() {
    super.initState();

    points.add(FlSpot(0, widget.sensor.value));

    widget.service.sensorStream(widget.sensor.name).listen((value) {
      setState(() {
        index += 1;
        points.add(FlSpot(index, value));

        if (points.length > 50) {
          points.removeAt(0);
        }
      });
    });
  }

  Color _c(double v) {
    if (v < widget.sensor.min) return Colors.red;
    if (v > widget.sensor.max) return Colors.orange;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    final last = points.last.y;

    return Scaffold(
      appBar: AppBar(title: Text("${widget.sensor.name} Grafiği")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: LineChart(
          LineChartData(
            lineBarsData: [
              LineChartBarData(
                spots: points,
                isCurved: true,
                color: _c(last),
                barWidth: 3,
                belowBarData: BarAreaData(
                  show: true,
                  color: _c(last).withOpacity(0.3),
                ),
              ),
            ],
            titlesData: FlTitlesData(),
          ),
        ),
      ),
    );
  }
}
