


import 'package:sensor_fusion/features/camera/domain/repositories/camera_repository.dart';

class ToggleFlash {
  final CameraRepository repository;
  ToggleFlash(this.repository);

  Future<void> call() =>repository.toggleFlash();
}