import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../fields/presentation/providers/fields_providers.dart';
import '../../../weather/presentation/providers/weather_providers.dart';
import '../../domain/entities/climate_alert.dart';
import '../../domain/services/alert_engine.dart';

final alertEngineProvider = Provider<AlertEngine>(
  (ref) => const AlertEngine(),
);

final activeAlertsProvider = Provider<List<ClimateAlert>>((ref) {
  final fields = ref.watch(fieldsProvider).value ?? const [];
  final engine = ref.watch(alertEngineProvider);
  final now = DateTime.now();
  final alerts = <ClimateAlert>[];

  for (final field in fields) {
    final forecast = ref.watch(
      weatherForecastProvider((
        fieldId: field.id,
        locationLabel: field.locationLabel,
      )),
    );
    alerts.addAll(engine.evaluate(field: field, forecast: forecast, now: now));
  }

  alerts.sort((a, b) {
    final bySeverity = a.severity.index.compareTo(b.severity.index);
    if (bySeverity != 0) return bySeverity;
    return a.start.compareTo(b.start);
  });
  return alerts;
});

final alertsForFieldProvider =
    Provider.family<List<ClimateAlert>, String>((ref, fieldId) {
      final field = ref.watch(fieldByIdProvider(fieldId));
      if (field == null) return const [];
      final forecast = ref.watch(
        weatherForecastProvider((
          fieldId: field.id,
          locationLabel: field.locationLabel,
        )),
      );
      return ref
          .watch(alertEngineProvider)
          .evaluate(field: field, forecast: forecast, now: DateTime.now());
    });
