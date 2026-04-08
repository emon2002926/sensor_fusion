



import 'package:sensor_fusion/features/camera/domain/repositories/camera_repository.dart';

class ToggleCamera {
  final CameraRepository repository;
  ToggleCamera( this.repository);

  Future<void> call() => repository.toggleCamera();
}