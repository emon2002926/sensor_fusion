import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/connectivity_bloc.dart';
import 'widgets/wifi_card_widget.dart';
import 'widgets/signal_radar_widget.dart';
import 'widgets/bluetooth_list_widget.dart';

class ConnectivityScreen extends StatefulWidget {
  const ConnectivityScreen({super.key});

  @override
  State<ConnectivityScreen> createState() => _ConnectivityScreenState();
}

class _ConnectivityScreenState extends State<ConnectivityScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ConnectivityBloc>().add(ConnectivityStreamStarted());
  }

  @override
  void dispose() {
    context.read<ConnectivityBloc>().add(ConnectivityBluetoothScanStopped());
    context.read<ConnectivityBloc>().add(ConnectivityStreamStopped());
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
          'CONNECTIVITY',
          style: TextStyle(
            color: Colors.white,
            fontSize: 13,
            letterSpacing: 6,
            fontWeight: FontWeight.w300,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<ConnectivityBloc, ConnectivityState>(
        builder: (context, state) {
          if (state is ConnectivityInitial) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.white24),
            );
          }

          if (state is ConnectivityError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.white38),
              ),
            );
          }

          if (state is ConnectivityLive) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // WiFi / Network card
                  WifiCardWidget(data: state.data),
                  const SizedBox(height: 40),
                  // Radar
                  SignalRadarWidget(
                    devices: state.data.bluetoothDevices,
                    isScanning: state.isScanning,
                  ),
                  const SizedBox(height: 32),
                  // BT device list
                  BluetoothListWidget(
                    devices: state.data.bluetoothDevices,
                    isScanning: state.isScanning,
                    onScanToggle: () {
                      if (state.isScanning) {
                        context.read<ConnectivityBloc>()
                            .add(ConnectivityBluetoothScanStopped());
                      } else {
                        context.read<ConnectivityBloc>()
                            .add(ConnectivityBluetoothScanStarted());
                      }
                    },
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