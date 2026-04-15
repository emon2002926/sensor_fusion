import '../repositories/connectivity_repository.dart';

class StopBluetoothScan {
  final ConnectivityRepository repository;
  StopBluetoothScan(this.repository);

  Future<void> call() => repository.stopBluetoothScan();
}