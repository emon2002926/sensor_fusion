import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/location_bloc.dart';
import 'widgets/live_compass_widget.dart';
import 'widgets/speed_arc_widget.dart';
import 'widgets/coordinates_card_widget.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  @override
  void initState() {
    super.initState();
    context.read<LocationBloc>().add(LocationPermissionRequested());
  }

  @override
  void dispose() {
    context.read<LocationBloc>().add(LocationStreamStopped());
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
          'LOCATION',
          style: TextStyle(
            color: Colors.white,
            fontSize: 13,
            letterSpacing: 6,
            fontWeight: FontWeight.w300,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<LocationBloc, LocationState>(
        builder: (context, state) {
          if (state is LocationInitial) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white24),
            );
          }

          if (state is LocationPermissionDenied) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.location_off,
                      color: Colors.white24,
                      size: 48,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      state.isPermanent
                          ? 'Location permission permanently denied.\nEnable it in device settings.'
                          : 'Location permission denied.',
                      style: const TextStyle(
                        color: Colors.white38,
                        height: 1.6,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (!state.isPermanent) ...[
                      const SizedBox(height: 24),
                      GestureDetector(
                        onTap: () => context
                            .read<LocationBloc>()
                            .add(LocationPermissionRequested()),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.white24),
                          ),
                          child: const Text(
                            'REQUEST AGAIN',
                            style: TextStyle(
                              color: Colors.white54,
                              fontSize: 12,
                              letterSpacing: 3,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }

          if (state is LocationError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.white38),
              ),
            );
          }

          if (state is LocationLive) {
            final data = state.data;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Compass
                  LiveCompassWidget(
                    heading: data.heading,
                    cardinal: data.cardinalDirection,
                  ),
                  const SizedBox(height: 40),
                  _Divider(),
                  const SizedBox(height: 40),
                  // Speed arc
                  SpeedArcWidget(
                    speedKmh: data.speedKmh,
                    speedState: data.speedState,
                  ),
                  const SizedBox(height: 40),
                  _Divider(),
                  const SizedBox(height: 40),
                  // Coordinates card
                  CoordinatesCardWidget(
                    latitude: data.latitude,
                    longitude: data.longitude,
                    altitude: data.altitude,
                    accuracy: data.accuracy,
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