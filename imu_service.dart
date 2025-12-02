import 'dart:async';
import 'package:sensors_plus/sensors_plus.dart';

class IMUService {
  // Streams untuk sensor
  final StreamController<AccelerometerEvent> _accelController = StreamController.broadcast();
  final StreamController<GyroscopeEvent> _gyroController = StreamController.broadcast();
  final StreamController<MagnetometerEvent> _magnetController = StreamController.broadcast();

  StreamSubscription? _accelSub;
  StreamSubscription? _gyroSub;
  StreamSubscription? _magnetSub;

  Stream<AccelerometerEvent> get accelerometerStream => _accelController.stream;
  Stream<GyroscopeEvent> get gyroscopeStream => _gyroController.stream;
  Stream<MagnetometerEvent> get magnetometerStream => _magnetController.stream;

  void initialize() {
    _accelSub = accelerometerEvents.listen((event) {
      _accelController.add(event);
    });

    _gyroSub = gyroscopeEvents.listen((event) {
      _gyroController.add(event);
    });

    _magnetSub = magnetometerEvents.listen((event) {
      _magnetController.add(event);
    });
  }

  void dispose() {
    _accelSub?.cancel();
    _gyroSub?.cancel();
    _magnetSub?.cancel();

    _accelController.close();
    _gyroController.close();
    _magnetController.close();
  }
}
