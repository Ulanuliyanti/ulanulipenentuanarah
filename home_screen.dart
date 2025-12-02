import 'package:flutter/material.dart';

// Services
import '../services/gps_service.dart';
import '../services/imu_service.dart';
import '../services/compass_service.dart';

// Widgets
import '../widgets/sensor_card.dart';
import '../widgets/compass_widget.dart';
import '../widgets/data_display_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // GPS Data
  double? latitude;
  double? longitude;
  double? altitude;
  double? speed;

  // IMU Data
  double accelerometerX = 0, accelerometerY = 0, accelerometerZ = 0;
  double gyroX = 0, gyroY = 0, gyroZ = 0;

  // Compass
  double heading = 0;

  @override
  void initState() {
    super.initState();
    startSensors();
  }

  void startSensors() async {
    // ========== GPS SERVICE ==========
    final location = GpsService();
    location.getLocation();
    location.location.onLocationChanged.listen((value) {
      setState(() {
        latitude = value.latitude;
        longitude = value.longitude;
        altitude = value.altitude;
        speed = value.speed;
      });
    });

    // ========== IMU SERVICE ==========
    final imu = IMUService();
    imu.startListening();

    imu.accelerometerStream.listen((event) {
      setState(() {
        accelerometerX = event.x;
        accelerometerY = event.y;
        accelerometerZ = event.z;
      });
    });

    imu.gyroscopeStream.listen((event) {
      setState(() {
        gyroX = event.x;
        gyroY = event.y;
        gyroZ = event.z;
      });
    });

    // ========== COMPASS SERVICE ==========
    CompassService().compassStream.listen((value) {
      setState(() {
        heading = value;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sensor Monitoring App"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // ===== GPS CARD =====
            SensorCard(
              title: "📡 GPS (GNSS) Data",
              values: [
                {"label": "Latitude", "value": latitude?.toStringAsFixed(6) ?? "--"},
                {"label": "Longitude", "value": longitude?.toStringAsFixed(6) ?? "--"},
                {"label": "Altitude", "value": "${altitude?.toStringAsFixed(2) ?? '--'} m"},
                {"label": "Speed", "value": "${speed?.toStringAsFixed(2) ?? '--'} m/s"},
              ],
            ),

            // ===== ACCELEROMETER =====
            SensorCard(
              title: "📱 Accelerometer",
              values: [
                {"label": "X", "value": accelerometerX.toStringAsFixed(2)},
                {"label": "Y", "value": accelerometerY.toStringAsFixed(2)},
                {"label": "Z", "value": accelerometerZ.toStringAsFixed(2)},
              ],
            ),

            // ===== GYROSCOPE =====
            SensorCard(
              title: "🔁 Gyroscope",
              values: [
                {"label": "X", "value": gyroX.toStringAsFixed(2)},
                {"label": "Y", "value": gyroY.toStringAsFixed(2)},
                {"label": "Z", "value": gyroZ.toStringAsFixed(2)},
              ],
            ),

            // ===== COMPASS DATA =====
            SensorCard(
              title: "🧭 Compass",
              values: [
                {"label": "Heading", "value": "${heading.toStringAsFixed(2)}°"},
              ],
            ),

            const SizedBox(height: 20),

            // ===== VISUAL COMPASS =====
            CompassWidget(heading: heading),

            const SizedBox(height: 20),

            // ===== OPTIONAL DATA TILE =====
            const Text(
              "Detail Sensor Values",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            DataDisplayTile(
              label: "Heading",
              value: "${heading.toStringAsFixed(2)}°",
              icon: Icons.explore,
              highlight: true,
            ),
          ],
        ),
      ),
    );
  }
}
