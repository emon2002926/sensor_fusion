import '../../domain/entities/environment_data.dart';
import '../../domain/repositories/environment_repository.dart';
import '../datasources/environment_datasource.dart';

class EnvironmentRepositoryImpl implements EnvironmentRepository {
  final EnvironmentDataSource dataSource;    // ✅ abstract type
  EnvironmentRepositoryImpl(this.dataSource);

  @override
  Stream<EnvironmentData> streamEnvironmentData() =>
      dataSource.streamEnvironment();

  @override
  void dispose() => dataSource.dispose();
}