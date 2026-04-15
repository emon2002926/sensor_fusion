import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sensor_fusion/core/widgets/buttons/app_button.dart';
import 'package:sensor_fusion/core/widgets/text/app_text.dart';
import 'package:sensor_fusion/features/location/presentation/location_screen.dart';
import 'package:sensor_fusion/features/motion/presentation/motion_screen.dart';

import '../../../core/di/injection_container.dart' as di;
import '../../../core/util/app_navigation.dart';
import '../../camera/presentation/bloc/camera_bloc.dart';
import '../../camera/presentation/camera_screen.dart';
import '../../connectivity/presentation/connectivity_screen.dart';
import '../../environment/presentation/environment_screen.dart';
class DashboardScreen extends StatefulWidget {
    const DashboardScreen({super.key});

    @override
    State<DashboardScreen> createState() => _DashboardScreenState();
  }

  class _DashboardScreenState extends State<DashboardScreen> {
    @override
    Widget build(BuildContext context) {
      return  Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Container(
            width: double.infinity,
            height: double.infinity,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppText(data: 'Dashboard Screen',color: Colors.black87,),
                  AppButton(buttonText: 'Camera',
                      onPressed: (){
                        AppNavigation.push(
                          const CameraScreen(),
                        );
                      }
                  ),
                  SizedBox(height: 20,),
                  AppButton(buttonText: 'motion',
                      onPressed: (){
                        AppNavigation.push(
                          const MotionScreen(),
                        );
                      }
                  ),
                  SizedBox(height: 20,),
                  AppButton(buttonText: 'Environment',
                      onPressed: (){
                        AppNavigation.push(
                          const EnvironmentScreen(),
                        );
                      }
                  ),
                  SizedBox(height: 20,),

                  AppButton(buttonText: 'Connectivity',
                      onPressed: (){
                        AppNavigation.push(
                          const ConnectivityScreen(),
                        );
                      }
                  ),

                  SizedBox(height: 20,),

                  AppButton(buttonText: 'Location ',
                      onPressed: (){
                        AppNavigation.push(
                          const LocationScreen(),
                        );
                      }
                  ),

                ],
              ),

            ),
          ),
        ),
      );

    }
  }
