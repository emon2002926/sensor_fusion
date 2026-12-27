# Sensor Fusion

A Flutter device-capability sample exploring how connectivity, Bluetooth and sensor-related features can be organized into separate presentation, domain and data layers.

## Start here: connectivity and Bluetooth scanning

1. [Connectivity BLoC](lib/features/connectivity/presentation/bloc/connectivity_bloc.dart) subscribes to a connectivity stream and maps live data or errors to presentation states. It also routes Bluetooth scan start and stop events to domain use cases.
2. [Connectivity domain layer](lib/features/connectivity/domain) defines the entities, repository contract and use cases.
3. [Connectivity repository implementation](lib/features/connectivity/data/repositories/connectivity_repository_impl.dart) delegates stream and scanning operations to a data-source abstraction.

Additional feature folders under [lib/features](lib/features) include camera, environment, location, motion and dashboard.

## Technical stack

- Flutter and Dart, flutter_bloc, get_it
- connectivity_plus, network_info_plus and flutter_blue_plus
- geolocator, flutter_compass and sensors_plus

See [pubspec.yaml](pubspec.yaml) for the declared packages and versions. This is an inspectable code sample. Device permissions and plugin availability vary by hardware and operating system; this README does not claim verified hardware support, release status or passing runtime tests.
