import 'package:flutter/material.dart';

import 'core/util/app_navigation.dart';
import 'features/connectivity/presentation/bloc/connectivity_bloc.dart';
import 'features/dashboard/presentation/dashboard_screen.dart';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/injection_container.dart' as di;
import 'features/camera/presentation/bloc/camera_bloc.dart';
import 'features/environment/presentation/bloc/environment_bloc.dart';
import 'features/location/presentation/bloc/location_bloc.dart';
import 'features/motion/presentation/bloc/motion_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait — change if your app needs landscape
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  // Boot all dependencies before app starts
  await di.initDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CameraBloc>(
          create: (_) => di.sl<CameraBloc>(),
        ),

        BlocProvider<EnvironmentBloc>(
          create: (_) => di.sl<EnvironmentBloc>(),
        ),
        BlocProvider<MotionBloc>(create: (_) => di.sl<MotionBloc>()),
        // BlocProvider<LocationBloc>(create: (_) => di.sl<LocationBloc>()),
        BlocProvider<ConnectivityBloc>(
          create: (_) => di.sl<ConnectivityBloc>(),
        ),
        BlocProvider<LocationBloc>(
          create: (_) => di.sl<LocationBloc>(),
        ),
      ],
      child: MaterialApp(
        title: 'Sensor Portfolio',
        navigatorKey: AppNavigation.navigatorKey,

        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: Colors.black,

          colorScheme: const ColorScheme.dark(
            primary: Colors.white,
            surface: Color(0xFF0A0A0A),
          ),
          useMaterial3: true,
        ),
        home: const DashboardScreen(),
      ),
    );
  }
}
