class LocationData {
  final double latitude;
  final double longitude;
  final double altitude;
  final double accuracy;        // meters
  final double speed;           // m/s
  final double speedAccuracy;
  final double heading;         // degrees 0-360
  final bool isMoving;
  final LocationPermissionStatus permissionStatus;

  const LocationData({
    this.latitude = 0,
    this.longitude = 0,
    this.altitude = 0,
    this.accuracy = 0,
    this.speed = 0,
    this.speedAccuracy = 0,
    this.heading = 0,
    this.isMoving = false,
    this.permissionStatus = LocationPermissionStatus.unknown,
  });

  // km/h for display
  double get speedKmh => speed * 3.6;

  // Cardinal direction from heading degrees
  String get cardinalDirection {
    if (heading >= 337.5 || heading < 22.5)  return 'N';
    if (heading < 67.5)                       return 'NE';
    if (heading < 112.5)                      return 'E';
    if (heading < 157.5)                      return 'SE';
    if (heading < 202.5)                      return 'S';
    if (heading < 247.5)                      return 'SW';
    if (heading < 292.5)                      return 'W';
    return 'NW';
  }

  SpeedState get speedState {
    if (speedKmh < 1)   return SpeedState.still;
    if (speedKmh < 10)  return SpeedState.walking;
    if (speedKmh < 30)  return SpeedState.jogging;
    if (speedKmh < 80)  return SpeedState.driving;
    return SpeedState.fast;
  }

  LocationData copyWith({
    double? latitude,
    double? longitude,
    double? altitude,
    double? accuracy,
    double? speed,
    double? speedAccuracy,
    double? heading,
    bool? isMoving,
    LocationPermissionStatus? permissionStatus,
  }) {
    return LocationData(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      altitude: altitude ?? this.altitude,
      accuracy: accuracy ?? this.accuracy,
      speed: speed ?? this.speed,
      speedAccuracy: speedAccuracy ?? this.speedAccuracy,
      heading: heading ?? this.heading,
      isMoving: isMoving ?? this.isMoving,
      permissionStatus: permissionStatus ?? this.permissionStatus,
    );
  }
}

enum LocationPermissionStatus { unknown, granted, denied, deniedForever }
enum SpeedState { still, walking, jogging, driving, fast }