class CameraData {
  final bool isInitialized;
  final bool isFrontCamera;
  final double zoomLevel;
  final double minZoom;
  final double maxZoom;
  final bool isFlashOn;
  final bool isRecording;

  const CameraData({
    required this.isInitialized,
    required this.isFrontCamera,
    required this.zoomLevel,
    required this.minZoom,
    required this.maxZoom,
    required this.isFlashOn,
    required this.isRecording,
  });

  CameraData copyWith({
    bool? isInitialized,
    bool? isFrontCamera,
    double? zoomLevel,
    double? minZoom,
    double? maxZoom,
    bool? isFlashOn,
    bool? isRecording,
  }) {
    return CameraData(
      isInitialized: isInitialized ?? this.isInitialized,
      isFrontCamera: isFrontCamera ?? this.isFrontCamera,
      zoomLevel: zoomLevel ?? this.zoomLevel,
      minZoom: minZoom ?? this.minZoom,
      maxZoom: maxZoom ?? this.maxZoom,
      isFlashOn: isFlashOn ?? this.isFlashOn,
      isRecording: isRecording ?? this.isRecording,
    );
  }
}