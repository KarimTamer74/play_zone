// utils/services/location_service.dart
import 'dart:async';

import 'package:geolocator/geolocator.dart';

class LocationService {
  StreamSubscription<Position>? _positionSub;

  Future<bool> requestServicePermission() async {
    bool isServiceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!isServiceEnabled) {
      await Geolocator.openLocationSettings();
      await Future.delayed(const Duration(seconds: 2));
      return await Geolocator.isLocationServiceEnabled();
    }
    return true;
  }

  Future<void> checkAndRequestLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      throw Exception('Location permission denied');
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permission denied forever');
    }
  }

  Future<Position> getCurrentLocation() async {
    return await Geolocator.getCurrentPosition(
      locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
    );
  }

  void startTracking({required void Function(Position) onUserMoved}) {
    _positionSub = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 5,
      ),
    ).listen(onUserMoved);
  }

  void stopTracking() {
    _positionSub?.cancel();
  }

  Future<void> checkPermissionAndGetLocation({
    required void Function(Position) onUserMoved,
  }) async {
    final isServiceEnabled = await requestServicePermission();
    if (!isServiceEnabled) {
      throw Exception('Location service is disabled');
    }

    await checkAndRequestLocationPermission();
    startTracking(onUserMoved: onUserMoved);
  }
}
