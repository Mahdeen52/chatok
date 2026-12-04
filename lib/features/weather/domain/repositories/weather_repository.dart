import '../entities/weather_forecast.dart';

abstract interface class WeatherRepository {
  WeatherForecast forecastFor({
    required String fieldId,
    required String locationLabel,
  });
}
