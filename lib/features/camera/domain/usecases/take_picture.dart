
import 'package:sensor_fusion/features/camera/domain/repositories/camera_repository.dart';

class TakePicture {
  CameraRepository repository;
  TakePicture(this.repository);

  Future<String?> call() =>repository.takePicture();

}