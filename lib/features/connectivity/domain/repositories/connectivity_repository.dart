import '../entities/connectivity_data.dart';

abstract class ConnectivityRepository {
  Stream<ConnectivityData> streamConnectivity();
  Future<void> startBluetoothScan();
  Future<void> stopBluetoothScan();
  void dispose();
}