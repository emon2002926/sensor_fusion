import 'package:sensor_fusion/features/motion/data/datasources/motion_sensor_datasource.dart';
import 'package:sensor_fusion/features/motion/domain/repositories/motion_repository_impl.dart';

import '../../domain/entities/motion_data.dart';

class MotionRepositoryImpl implements MotionRepository {
  final MotionDataSource dataSource;      // ✅ abstract type
  MotionRepositoryImpl(this.dataSource);

  @override
  void dispose()=> dataSource.dispose();

  @override
  Stream<MotionData> streamMotionData() => dataSource.streamMotion();
}