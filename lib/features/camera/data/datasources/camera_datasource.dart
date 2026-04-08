



import 'package:camera/camera.dart';

abstract class CameraDataSource {
  Future<List<CameraDescription>> getAvailableCameras();
  Future<CameraController> createController(
      CameraDescription camera,
      ResolutionPreset present,
      );
  Future<void> disposeController(CameraController controller);
}
class CameraDatasourceImpl implements CameraDataSource{
  @override
  Future<CameraController> createController(
      CameraDescription camera,
      ResolutionPreset present) async{
    final controller = CameraController(camera,present,enableAudio: true,imageFormatGroup: ImageFormatGroup.jpeg);
    await controller.initialize();
    return controller;


  }

  @override
  Future<void> disposeController(CameraController controller) async{
    await controller.dispose();
  }

  @override
  Future<List<CameraDescription>> getAvailableCameras() async {
    return await availableCameras();
  }

}