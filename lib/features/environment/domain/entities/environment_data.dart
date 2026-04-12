class EnvironmentData {
  final double pressure;      // hPa — barometer
  final double altitude;      // meters derived from pressure
  final double lightLevel;    // lux — ambient light
  final bool barometerAvailable;
  final bool lightAvailable;

  const EnvironmentData({
    this.pressure = 0,
    this.altitude = 0,
    this.lightLevel = 0,
    this.barometerAvailable = false,
    this.lightAvailable = false,
  });

  // Derived — pressure category
  WeatherPressureState get pressureState {
    if (pressure <= 0) return WeatherPressureState.unknown;
    if (pressure < 1000) return WeatherPressureState.stormy;
    if (pressure < 1013) return WeatherPressureState.rainy;
    if (pressure < 1020) return WeatherPressureState.cloudy;
    return WeatherPressureState.clear;
  }

  // Derived — light category
  LightCondition get lightCondition {
    if (lightLevel < 10) return LightCondition.dark;
    if (lightLevel < 200) return LightCondition.dim;
    if (lightLevel < 1000) return LightCondition.indoor;
    if (lightLevel < 10000) return LightCondition.cloudy;
    return LightCondition.bright;
  }

  // Standard altitude formula from pressure
  // altitude = 44330 * (1 - (pressure/1013.25)^0.1903)
  static double pressureToAltitude(double hpa) {
    if (hpa <= 0) return 0;
    return 44330 * (1 - (hpa / 1013.25) * (hpa / 1013.25) * 0.1903);
  }
}

enum WeatherPressureState { unknown, stormy, rainy, cloudy, clear }
enum LightCondition { dark, dim, indoor, cloudy, bright }