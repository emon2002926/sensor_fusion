import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sensor_fusion/core/widgets/buttons/app_button.dart';
import 'package:sensor_fusion/core/widgets/text/app_text.dart';

import '../../../core/di/injection_container.dart' as di;
import '../../../core/util/app_navigation.dart';
import '../../camera/presentation/bloc/camera_bloc.dart';
import '../../camera/presentation/camera_screen.dart';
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
          child: Center(
            child: Column(
              children: [
                AppText(data: 'Dashboard Screen',color: Colors.black87,),
                AppButton(buttonText: 'Camera',
                    onPressed: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CameraScreen()),
                      );
                    }
                )
              ],
            ),

          ),
        ),
      );

    }
  }
