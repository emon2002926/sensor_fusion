import 'package:camera/camera.dart';
import 'package:sensor_fusion/features/camera/data/datasources/camera_datasource.dart';
import 'package:sensor_fusion/features/camera/domain/repositories/camera_repository.dart';

class CameraRepositoryImpl implements CameraRepository{
  final CameraDataSource dataSource;

  CameraRepositoryImpl(this.dataSource);

  CameraController? _controller;
  List<CameraDescription> _cameras = [];
  bool _isFront = false;
  double _minZoom = 1.0;
  double _maxZoom = 1.0;

  @override
  CameraController? get controller => _controller;

  @override
  double get maxZoom => _maxZoom;

  @override
  double get minZoom => _minZoom;



  @override
  Future<void> initializeCamera({bool useFrontCamera = false})async {
    _cameras = await dataSource.getAvailableCameras();
    _isFront = useFrontCamera;
    final selected = _cameras.firstWhere((c) =>c.lensDirection==
        (_isFront? CameraLensDirection.front: CameraLensDirection.back),
      orElse: () => _cameras.first
    );

    if(_controller != null){
      await dataSource.disposeController(_controller!);
    }

    _controller = await dataSource.createController(selected, ResolutionPreset.high);

    _minZoom = await  _controller!.getMinZoomLevel();
    _maxZoom = await _controller!.getMaxZoomLevel();

  }

  @override
  Future<void> disposeCamera() async{
    if(_controller !=null){
      await dataSource.disposeController(_controller!);
      _controller = null;
    }

  }



  @override
  Future<void> setZoom(double zoom) async{
   await _controller!.setZoomLevel(zoom.clamp(_minZoom, _maxZoom));
  }

  @override
  Future<void> startVideoRecording() async{
    if(_controller == null || _controller!.value.isRecordingVideo) return ;
    await _controller!.startVideoRecording();


  }

  @override
  Future<String?> stopVideoRecording() async {
    if (_controller == null || !_controller!.value.isRecordingVideo) return null;
    final file = await _controller!.stopVideoRecording();
    return file.path;
  }

  @override
  Future<String?> takePicture()async {
    if(_controller == null || !_controller!.value.isInitialized) return null;
    final file = await _controller!.takePicture();
    return file.path;

  }

  @override
  Future<void> toggleCamera()async {
    await initializeCamera(useFrontCamera: !_isFront);

  }

  @override
  Future<void> toggleFlash() async{
    if(_controller == null)return;
    final current = _controller!.value.flashMode;
    await _controller!.setFlashMode(
      current == FlashMode.off ? FlashMode.torch :FlashMode.off,
    );

  }


}