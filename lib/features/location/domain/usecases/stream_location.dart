import '../entities/location_data.dart';
import '../repositories/location_repository.dart';

class StreamLocation {
  final LocationRepository repository;
  StreamLocation(this.repository);

  Stream<LocationData> call() => repository.streamLocation();
}