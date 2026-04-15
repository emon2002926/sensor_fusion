// Camera
import 'package:get_it/get_it.dart';
import '../../features/camera/data/datasources/camera_datasource.dart';
import '../../features/camera/data/repositories/camera_repository_impl.dart';
import '../../features/camera/domain/repositories/camera_repository.dart';
import '../../features/camera/domain/usecases/initialize_camera.dart';
import '../../features/camera/domain/usecases/set_zoom.dart';
import '../../features/camera/domain/usecases/take_picture.dart';
import '../../features/camera/domain/usecases/toggle_camera.dart';
import '../../features/camera/domain/usecases/toggle_flash.dart';
import '../../features/camera/presentation/bloc/camera_bloc.dart';
import '../../features/connectivity/data/datasources/connectivity_datasource.dart';
import '../../features/connectivity/data/repositories/connectivity_repository_impl.dart';
import '../../features/connectivity/domain/repositories/connectivity_repository.dart';
import '../../features/connectivity/domain/usecases/start_bluetooth_scan.dart';
import '../../features/connectivity/domain/usecases/stop_bluetooth_scan.dart';
import '../../features/connectivity/domain/usecases/stream_connectivity.dart';
import '../../features/connectivity/presentation/bloc/connectivity_bloc.dart';
import '../../features/environment/data/datasources/environment_datasource.dart';
import '../../features/environment/data/repositories/environment_repository_impl.dart';
import '../../features/environment/domain/repositories/environment_repository.dart';
import '../../features/environment/domain/usecases/stream_environment_data.dart';
import '../../features/environment/presentation/bloc/environment_bloc.dart';
import '../../features/location/data/datasources/location_datasource.dart';
import '../../features/location/data/repositories/location_repository_impl.dart';
import '../../features/location/domain/repositories/location_repository.dart';
import '../../features/location/domain/usecases/request_location_permission.dart';
import '../../features/location/domain/usecases/stream_location.dart';
import '../../features/location/presentation/bloc/location_bloc.dart';
import '../../features/motion/data/datasources/motion_sensor_datasource.dart';
import '../../features/motion/data/repositories/motion_repository_impl.dart';
import '../../features/motion/domain/repositories/motion_repository_impl.dart';
import '../../features/motion/domain/usecases/stream_motion_data.dart';
import '../../features/motion/presentation/bloc/motion_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  _initCamera();
  _initMotion();    // plug in next feature here
  // _initLocation();
  _initEnvironment();
  _initConnectivity();
  _initLocation();


}

void _initMotion() {
  sl.registerLazySingleton<MotionDataSource>(() => MotionDataSourceImpl());
  sl.registerLazySingleton<MotionRepository>(
        () => MotionRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => StreamMotionData(sl()));
  sl.registerFactory(
        () => MotionBloc(streamMotionData: sl()),
  );
}

void _initCamera() {
  // DataSource
  sl.registerLazySingleton<CameraDataSource>(
        () => CameraDatasourceImpl(),
  );

  // Repository
  sl.registerLazySingleton<CameraRepository>(
        () => CameraRepositoryImpl(sl()),
  );

  // UseCases
  sl.registerLazySingleton(() => InitializeCamera(sl()));
  sl.registerLazySingleton(() => ToggleFlash(sl()));
  sl.registerLazySingleton(() => ToggleCamera(sl()));
  sl.registerLazySingleton(() => SetZoom(sl()));
  sl.registerLazySingleton(() => TakePicture(sl()));

  // BLoC — factory so each screen gets a fresh instance
  sl.registerFactory(
        () => CameraBloc(
      repository: sl(),
      initializeCamera: sl(),
      toggleFlash: sl(),
      toggleCamera: sl(),
      setZoom: sl(),
      takePicture: sl(),
    ),
  );
}

void _initEnvironment() {
  sl.registerLazySingleton<EnvironmentDataSource>(
        () => EnvironmentDataSourceImpl(),
  );
  sl.registerLazySingleton<EnvironmentRepository>(
        () => EnvironmentRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => StreamEnvironmentData(sl()));
  sl.registerFactory(
        () => EnvironmentBloc(streamEnvironmentData: sl()),
  );
}

void _initConnectivity() {
  sl.registerLazySingleton<ConnectivityDataSource>(
        () => ConnectivityDataSourceImpl(),
  );
  sl.registerLazySingleton<ConnectivityRepository>(
        () => ConnectivityRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => StreamConnectivity(sl()));
  sl.registerLazySingleton(() => StartBluetoothScan(sl()));
  sl.registerLazySingleton(() => StopBluetoothScan(sl()));
  sl.registerFactory(() => ConnectivityBloc(
    streamConnectivity: sl(),
    startBluetoothScan: sl(),
    stopBluetoothScan: sl(),
  ));
}

void _initLocation() {
  sl.registerLazySingleton<LocationDataSource>(
        () => LocationDataSourceImpl(),
  );
  sl.registerLazySingleton<LocationRepository>(
        () => LocationRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => StreamLocation(sl()));
  sl.registerLazySingleton(() => RequestLocationPermission(sl()));
  sl.registerFactory(() => LocationBloc(
    streamLocation: sl(),
    requestPermission: sl(),
  ));
}
