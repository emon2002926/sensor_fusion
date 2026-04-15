import '../entities/connectivity_data.dart';
import '../repositories/connectivity_repository.dart';

class StreamConnectivity {
  final ConnectivityRepository repository;
  StreamConnectivity(this.repository);

  Stream<ConnectivityData> call() => repository.streamConnectivity();
}