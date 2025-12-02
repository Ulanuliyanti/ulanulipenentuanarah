import 'dart:async';
import 'package:geolocator/geolocator.dart';

class GPSService {
  StreamSubscription<Position>? _positionStream;
  final StreamController<Position> _gpsController = StreamController.broadcast();

  Stream<Position> get gpsStream => _gpsController.stream;

  Future<void> initialize() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      throw Exception("GPS tidak aktif. Harap aktifkan lokasi.");
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Izin lokasi ditolak permanen.");
    }

    _positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 1,
      ),
    ).listen((Position pos) {
      _gpsController.add(pos);
    });
  }

  void dispose() {
    _positionStream?.cancel();
    _gpsController.close();
  }
}
