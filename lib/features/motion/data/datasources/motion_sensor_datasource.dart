import 'dart:math';

import 'package:sensor_fusion/features/motion/domain/entities/motion_data.dart';
import 'package:sensors_plus/sensors_plus.dart';

abstract class MotionDataSource {
  Stream<MotionData> streamMotion();
  void dispose();

}

class MotionDataSourceImpl implements MotionDataSource{

double _gx = 0,_gy=0,_gz=0;




  @override
  void dispose() {
    // TODO: implement dispose
  }

  @override
  Stream<MotionData> streamMotion() {

    // Side-track gyro updates into local vars
    gyroscopeEventStream().listen((e) {
      _gx = e.x;
      _gy = e.y;
      _gz = e.z;
    });

    return accelerometerEventStream().map((e)=>MotionData(
      accelX: e.x,
      accelY: e.y,
      accelZ: e.z,
      gyroX: _gx,
      gyroY: _gy,
      gyroZ: _gz,
    ));

  }



}