import '../../domain/entities/location_data.dart';
import '../../domain/repositories/location_repository.dart';
import '../datasources/location_datasource.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationDataSource dataSource;    // ✅ abstract type
  LocationRepositoryImpl(this.dataSource);

  @override
  Stream<LocationData> streamLocation() => dataSource.streamLocation();

  @override
  Future<LocationPermissionStatus> requestPermission() =>
      dataSource.requestPermission();

  @override
  void dispose() => dataSource.dispose();
}