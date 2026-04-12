import '../entities/environment_data.dart';

abstract class EnvironmentRepository {
  Stream<EnvironmentData> streamEnvironmentData();
  void dispose();
}