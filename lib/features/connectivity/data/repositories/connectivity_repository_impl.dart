import '../../domain/entities/connectivity_data.dart';
import '../../domain/repositories/connectivity_repository.dart';
import '../datasources/connectivity_datasource.dart';

class ConnectivityRepositoryImpl implements ConnectivityRepository {
  final ConnectivityDataSource dataSource;   // ✅ abstract type
  ConnectivityRepositoryImpl(this.dataSource);

  @override
  Stream<ConnectivityData> streamConnectivity() =>
      dataSource.streamConnectivity();

  @override
  Future<void> startBluetoothScan() => dataSource.startBluetoothScan();

  @override
  Future<void> stopBluetoothScan() => dataSource.stopBluetoothScan();

  @override
  void dispose() => dataSource.dispose();
}