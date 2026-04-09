import 'package:sensor_fusion/features/motion/domain/repositories/motion_repository_impl.dart';

import '../entities/motion_data.dart';


class StreamMotionData {
  final MotionRepository repository;
  StreamMotionData(this.repository);

  Stream<MotionData> call() => repository.streamMotionData();
}