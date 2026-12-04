import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/mock_weather_repository.dart';
import '../../domain/entities/weather_forecast.dart';
import '../../domain/repositories/weather_repository.dart';

typedef WeatherRequest = ({String fieldId, String locationLabel});

final weatherRepositoryProvider = Provider<WeatherRepository>(
  (ref) => const MockWeatherRepository(),
);

final weatherForecastProvider =
    Provider.family<WeatherForecast, WeatherRequest>((ref, request) {
      return ref
          .watch(weatherRepositoryProvider)
          .forecastFor(
            fieldId: request.fieldId,
            locationLabel: request.locationLabel,
          );
    });
