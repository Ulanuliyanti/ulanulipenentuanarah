import 'dart:async';
import 'package:flutter_compass/flutter_compass.dart';

class CompassService {
  final StreamController<double> _headingController = StreamController.broadcast();
  StreamSubscription? _compassSub;

  Stream<double> get headingStream => _headingController.stream;

  void initialize() {
    _compassSub = FlutterCompass.events?.listen((event) {
      if (event.heading != null) {
        _headingController.add(event.heading!);
      }
    });
  }

  void dispose() {
    _compassSub?.cancel();
    _headingController.close();
  }
}
