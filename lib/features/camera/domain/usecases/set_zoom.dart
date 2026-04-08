
import 'package:sensor_fusion/features/camera/domain/repositories/camera_repository.dart';

class SetZoom {
  final CameraRepository repository;
  SetZoom(this.repository);

  Future<void> call(double zoom) =>repository.setZoom(zoom);
}