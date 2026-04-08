

import 'package:sensor_fusion/features/camera/domain/repositories/camera_repository.dart';

class InitializeCamera {
  final CameraRepository repository;
  InitializeCamera( this.repository);

  Future<void> call({bool useFrontCamera = true})=>
      repository.initializeCamera(useFrontCamera: useFrontCamera);
}