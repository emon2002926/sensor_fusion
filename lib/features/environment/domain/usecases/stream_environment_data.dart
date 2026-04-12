import '../entities/environment_data.dart';
import '../repositories/environment_repository.dart';

class StreamEnvironmentData {
  final EnvironmentRepository repository;
  StreamEnvironmentData(this.repository);

  Stream<EnvironmentData> call() => repository.streamEnvironmentData();
}