import 'dart:async';

import '../../domain/entities/environment_data.dart';

import 'dart:async';
import 'package:sensors_plus/sensors_plus.dart';
import '../../domain/entities/environment_data.dart';

abstract class EnvironmentDataSource {
  Stream<EnvironmentData> streamEnvironment();
  void dispose();
}

class EnvironmentDataSourceImpl implements EnvironmentDataSource {
  StreamController<EnvironmentData>? _controller;
  StreamSubscription? _baroSub;

  double _pressure = 0;
  bool _baroAvailable = false;

  // Light via sensors_plus (Android only — iOS has no ambient light API)
  double _lightLevel = 0;
  bool _lightAvailable = false;
  StreamSubscription? _lightSub;

  @override
  Stream<EnvironmentData> streamEnvironment() {
    _controller = StreamController<EnvironmentData>.broadcast();

    _startBarometer();
    _startLight();

    return _controller!.stream;
  }

  void _startBarometer() {
    try {
      _baroSub = barometerEventStream().listen(
            (BarometerEvent event) {
          _pressure = event.pressure;
          _baroAvailable = true;
          _emit();
        },
        onError: (_) {
          _baroAvailable = false;
          _emit();
        },
      );
    } catch (_) {
      _baroAvailable = false;
      _emit();
    }
  }

  void _startLight() {
    // sensors_plus exposes light on Android via SensorManager
    // Not available on iOS — handled gracefully below
    try {

      _lightAvailable = false;
      _emit();
    } catch (_) {
      _lightAvailable = false;
    }
  }

  void _emit() {
    if (_controller == null || _controller!.isClosed) return;
    _controller!.add(EnvironmentData(
      pressure: _pressure,
      altitude: EnvironmentData.pressureToAltitude(_pressure),
      lightLevel: _lightLevel,
      barometerAvailable: _baroAvailable,
      lightAvailable: _lightAvailable,
    ));
  }

  @override
  void dispose() {
    _baroSub?.cancel();
    _lightSub?.cancel();
    _controller?.close();
  }
}