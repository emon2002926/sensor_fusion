import '../entities/motion_data.dart';

abstract class MotionRepository {
  Stream<MotionData> streamMotionData();
  void dispose();
}