import '../repositories/connectivity_repository.dart';

class StartBluetoothScan {
  final ConnectivityRepository repository;
  StartBluetoothScan(this.repository);

  Future<void> call() => repository.startBluetoothScan();
}