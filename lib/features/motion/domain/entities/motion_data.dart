class MotionData {
  // Accelerometer — tilt in each axis (m/s²)
  final double accelX;
  final double accelY;
  final double accelZ;

  // Gyroscope — rotation rate (rad/s)
  final double gyroX;
  final double gyroY;
  final double gyroZ;

  const MotionData({
    this.accelX = 0,
    this.accelY = 0,
    this.accelZ = 0,
    this.gyroX = 0,
    this.gyroY = 0,
    this.gyroZ = 0,
  });

  // Derived — how hard the device is being shaken
  double get shakeMagnitude =>
      (accelX * accelX + accelY * accelY + accelZ * accelZ);

  // Derived — roll angle in radians (left/right tilt)
  double get roll => accelX / 9.8;

  // Derived — pitch angle in radians (forward/back tilt)
  double get pitch => accelY / 9.8;
}