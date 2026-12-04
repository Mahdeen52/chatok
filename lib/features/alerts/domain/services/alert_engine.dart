import 'dart:math' as math;

import '../../../fields/domain/entities/field.dart';
import '../../../weather/domain/entities/weather_forecast.dart';
import '../entities/climate_alert.dart';

/// Derives alerts from public forecast data. The app never claims to issue
/// its own disaster forecasts — it applies configurable thresholds.
class AlertEngine {
  const AlertEngine();

  static const heavyRainMm = 50.0;
  static const waterloggingMm = 120.0;
  static const drySpellMm = 5.0;
  static const heatC = 35.0;

  List<ClimateAlert> evaluate({
    required Field field,
    required WeatherForecast forecast,
    required DateTime now,
  }) {
    if (forecast.days.isEmpty) return const [];
    final alerts = <ClimateAlert>[];
    final totalRain = forecast.days.fold<double>(
      0,
      (sum, day) => sum + day.rainfallMm,
    );

    WeatherDay? heaviest;
    for (final day in forecast.days) {
      if (day.rainfallMm >= heavyRainMm &&
          (heaviest == null || day.rainfallMm > heaviest.rainfallMm)) {
        heaviest = day;
      }
    }
    if (heaviest != null) {
      final start = DateTime(
        heaviest.date.year,
        heaviest.date.month,
        heaviest.date.day,
      );
      alerts.add(
        ClimateAlert(
          id: '${field.id}-heavy-rain',
          fieldId: field.id,
          type: ClimateAlertType.heavyRain,
          severity: heaviest.rainfallMm >= 80
              ? AlertSeverity.high
              : AlertSeverity.medium,
          start: start,
          end: start.add(const Duration(hours: 48)),
          metricValue: heaviest.rainfallMm,
        ),
      );
    }

    if (totalRain >= waterloggingMm) {
      alerts.add(
        ClimateAlert(
          id: '${field.id}-waterlogging',
          fieldId: field.id,
          type: ClimateAlertType.waterlogging,
          severity: totalRain >= 150
              ? AlertSeverity.high
              : AlertSeverity.medium,
          start: now,
          end: now.add(const Duration(days: 3)),
          metricValue: totalRain,
        ),
      );
    }

    if (totalRain < drySpellMm) {
      alerts.add(
        ClimateAlert(
          id: '${field.id}-dry-spell',
          fieldId: field.id,
          type: ClimateAlertType.drySpell,
          severity: totalRain == 0
              ? AlertSeverity.high
              : AlertSeverity.medium,
          start: now,
          end: now.add(Duration(days: forecast.days.length)),
          metricValue: forecast.days.length.toDouble(),
        ),
      );
    }

    final hottest = forecast.days.fold<double>(
      0,
      (value, day) => math.max(value, day.maxC),
    );
    if (hottest >= heatC) {
      final day = forecast.days.firstWhere((item) => item.maxC == hottest);
      final start = DateTime(day.date.year, day.date.month, day.date.day);
      alerts.add(
        ClimateAlert(
          id: '${field.id}-heat',
          fieldId: field.id,
          type: ClimateAlertType.heatwave,
          severity: hottest >= 38 ? AlertSeverity.high : AlertSeverity.medium,
          start: start,
          end: start.add(const Duration(hours: 24)),
          metricValue: hottest,
        ),
      );
    }

    alerts.sort((a, b) {
      final bySeverity = a.severity.index.compareTo(b.severity.index);
      if (bySeverity != 0) return bySeverity;
      return a.start.compareTo(b.start);
    });
    return alerts;
  }
}
