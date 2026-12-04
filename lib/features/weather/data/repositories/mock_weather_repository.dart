import '../../domain/entities/weather_forecast.dart';
import '../../domain/repositories/weather_repository.dart';

/// Public-data-shaped mock. The forecast UI and alert thresholds behave the
/// same way they will when the Open-Meteo client replaces this class.
class MockWeatherRepository implements WeatherRepository {
  const MockWeatherRepository();

  @override
  WeatherForecast forecastFor({
    required String fieldId,
    required String locationLabel,
  }) {
    final data = switch (fieldId) {
      'field-coastal' => (
        rainfall: [4.0, 24.0, 92.0, 44.0, 8.0, 0.0, 0.0],
        min: [20.0, 20.0, 21.0, 20.0, 19.0, 18.0, 18.0],
        max: [29.0, 28.0, 27.0, 27.0, 28.0, 29.0, 29.0],
        chance: [30, 60, 95, 80, 35, 10, 5],
        conditions: [
          WeatherCondition.cloudy,
          WeatherCondition.rain,
          WeatherCondition.storm,
          WeatherCondition.rain,
          WeatherCondition.cloudy,
          WeatherCondition.clear,
          WeatherCondition.clear,
        ],
      ),
      'field-garden' => (
        rainfall: [0.0, 0.0, 8.0, 3.0, 0.0, 0.0, 0.0],
        min: [18.0, 18.0, 19.0, 19.0, 18.0, 17.0, 17.0],
        max: [30.0, 30.0, 29.0, 29.0, 30.0, 30.0, 31.0],
        chance: [5, 5, 45, 25, 5, 5, 5],
        conditions: [
          WeatherCondition.clear,
          WeatherCondition.clear,
          WeatherCondition.cloudy,
          WeatherCondition.cloudy,
          WeatherCondition.clear,
          WeatherCondition.clear,
          WeatherCondition.clear,
        ],
      ),
      _ => (
        rainfall: [0.0, 2.0, 58.0, 18.0, 0.0, 0.0, 0.0],
        min: [19.0, 18.0, 20.0, 19.0, 18.0, 17.0, 18.0],
        max: [29.0, 28.0, 27.0, 28.0, 29.0, 30.0, 29.0],
        chance: [5, 20, 88, 65, 10, 5, 5],
        conditions: [
          WeatherCondition.clear,
          WeatherCondition.cloudy,
          WeatherCondition.rain,
          WeatherCondition.rain,
          WeatherCondition.clear,
          WeatherCondition.clear,
          WeatherCondition.clear,
        ],
      ),
    };

    final today = DateTime.now();
    final start = DateTime(today.year, today.month, today.day);
    final days = List<WeatherDay>.generate(7, (index) {
      return WeatherDay(
        date: start.add(Duration(days: index)),
        minC: data.min[index],
        maxC: data.max[index],
        rainfallMm: data.rainfall[index],
        rainChance: data.chance[index],
        condition: data.conditions[index],
      );
    });

    return WeatherForecast(
      locationLabel: locationLabel,
      days: days,
      temperatureC: data.max.first - 1,
      humidityPct: fieldId == 'field-coastal' ? 79 : 64,
      windKph: fieldId == 'field-coastal' ? 14 : 9,
      condition: data.conditions.first,
      fetchedAt: DateTime.now().subtract(const Duration(hours: 2)),
    );
  }
}
