import 'dart:async';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';

import '../../domain/entities/location_data.dart';

abstract class LocationDataSource {
  Stream<LocationData> streamLocation();
  Future<LocationPermissionStatus> requestPermission();
  void dispose();
}

class LocationDataSourceImpl implements LocationDataSource {
  final StreamController<LocationData> _controller =
  StreamController<LocationData>.broadcast();

  StreamSubscription? _positionSub;
  StreamSubscription? _compassSub;

  LocationData _current = const LocationData();
  double _heading = 0;

  @override
  Future<LocationPermissionStatus> requestPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return LocationPermissionStatus.denied;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    switch (permission) {
      case LocationPermission.always:
      case LocationPermission.whileInUse:
        return LocationPermissionStatus.granted;
      case LocationPermission.deniedForever:
        return LocationPermissionStatus.deniedForever;
      default:
        return LocationPermissionStatus.denied;
    }
  }

  @override
  Stream<LocationData> streamLocation() {
    _startCompass();
    _startPosition();
    return _controller.stream;
  }

  void _startCompass() {
    _compassSub = FlutterCompass.events?.listen((event) {
      _heading = event.heading ?? 0;
      // Normalize negative headings
      if (_heading < 0) _heading += 360;
      _current = _current.copyWith(heading: _heading);
      _emit();
    });
  }

  void _startPosition() {
    const settings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 2,       // emit only when moved 2 meters
    );

    _positionSub = Geolocator.getPositionStream(
      locationSettings: settings,
    ).listen(
          (Position pos) {
        _current = _current.copyWith(
          latitude: pos.latitude,
          longitude: pos.longitude,
          altitude: pos.altitude,
          accuracy: pos.accuracy,
          speed: pos.speed < 0 ? 0 : pos.speed,
          speedAccuracy: pos.speedAccuracy,
          heading: pos.heading >= 0 ? pos.heading : _heading,
          isMoving: pos.speed > 0.5,
          permissionStatus: LocationPermissionStatus.granted,
        );
        _emit();
      },
      onError: (_) {
        _current = _current.copyWith(
          permissionStatus: LocationPermissionStatus.denied,
        );
        _emit();
      },
    );
  }

  void _emit() {
    if (!_controller.isClosed) _controller.add(_current);
  }

  @override
  void dispose() {
    _positionSub?.cancel();
    _compassSub?.cancel();
    _controller.close();
  }
}