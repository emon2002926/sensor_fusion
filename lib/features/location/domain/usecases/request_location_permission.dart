import '../entities/location_data.dart';
import '../repositories/location_repository.dart';

class RequestLocationPermission {
  final LocationRepository repository;
  RequestLocationPermission(this.repository);

  Future<LocationPermissionStatus> call() => repository.requestPermission();
}