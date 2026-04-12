import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/environment_bloc.dart';

import 'widgets/pressure_wave_widget.dart';
import 'widgets/light_meter_widget.dart';

class EnvironmentScreen extends StatefulWidget {
  const EnvironmentScreen({super.key});

  @override
  State<EnvironmentScreen> createState() => _EnvironmentScreenState();
}

class _EnvironmentScreenState extends State<EnvironmentScreen> {
  @override
  void initState() {
    super.initState();
    context.read<EnvironmentBloc>().add(EnvironmentStreamStarted());
  }

  @override
  void dispose() {
    context.read<EnvironmentBloc>().add(EnvironmentStreamStopped());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'ENVIRONMENT',
          style: TextStyle(
            color: Colors.white,
            fontSize: 13,
            letterSpacing: 6,
            fontWeight: FontWeight.w300,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<EnvironmentBloc, EnvironmentState>(
        builder: (context, state) {
          if (state is EnvironmentInitial) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white24),
            );
          }

          if (state is EnvironmentUnavailable) {
            return const Center(
              child: Text(
                'Environment sensors\nunavailable on this device',
                style: TextStyle(color: Colors.white38),
                textAlign: TextAlign.center,
              ),
            );
          }

          if (state is EnvironmentLive) {
            final data = state.data;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Barometer not available — show placeholder
                  if (!data.barometerAvailable)
                    _UnavailableTile(label: 'BAROMETER NOT AVAILABLE')
                  else
                    PressureWaveWidget(
                      pressure: data.pressure,
                      state: data.pressureState,
                      altitude: data.altitude,
                    ),

                  const SizedBox(height: 48),
                  _Divider(),
                  const SizedBox(height: 48),

                  // Light sensor not available — show placeholder
                  if (!data.lightAvailable)
                    _UnavailableTile(label: 'LIGHT SENSOR NOT AVAILABLE')
                  else
                    LightMeterWidget(
                      lightLevel: data.lightLevel,
                      condition: data.lightCondition,
                    ),

                  const SizedBox(height: 40),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: Colors.white12)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text('////', style: TextStyle(color: Colors.white12)),
        ),
        Expanded(child: Divider(color: Colors.white12)),
      ],
    );
  }
}

class _UnavailableTile extends StatelessWidget {
  final String label;
  const _UnavailableTile({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white24,
          fontSize: 11,
          letterSpacing: 3,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}