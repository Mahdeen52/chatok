import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../domain/entities/weather_forecast.dart';

String weatherConditionLabel(BuildContext context, WeatherCondition condition) {
  final l10n = context.l10n;
  return switch (condition) {
    WeatherCondition.clear => l10n.weatherClear,
    WeatherCondition.cloudy => l10n.weatherCloudy,
    WeatherCondition.rain => l10n.weatherRain,
    WeatherCondition.storm => l10n.weatherStorm,
  };
}

IconData weatherConditionIcon(WeatherCondition condition) {
  return switch (condition) {
    WeatherCondition.clear => Icons.wb_sunny_rounded,
    WeatherCondition.cloudy => Icons.wb_cloudy_rounded,
    WeatherCondition.rain => Icons.water_drop_rounded,
    WeatherCondition.storm => Icons.thunderstorm_rounded,
  };
}

Color weatherConditionColor(WeatherCondition condition) {
  return switch (condition) {
    WeatherCondition.clear => AppColors.sun,
    WeatherCondition.cloudy => AppColors.inkMuted,
    WeatherCondition.rain => AppColors.water,
    WeatherCondition.storm => AppColors.info,
  };
}
