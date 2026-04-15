import '../entities/location_data.dart';

abstract class LocationRepository {
  Stream<LocationData> streamLocation();
  Future<LocationPermissionStatus> requestPermission();
  void dispose();
}