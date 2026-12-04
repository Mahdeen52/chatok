import 'dart:math' as math;

import '../../domain/entities/soil_reading.dart';

/// Simulated probe. Every reading carries its source so the UI can never
/// present it as a real hardware measurement.
class SimulatedProbe {
  const SimulatedProbe();

  SoilReading read({
    required String fieldId,
    required ProbePreset preset,
  }) {
    final random = math.Random();
    final base = switch (preset) {
      ProbePreset.saline => (ph: 8.1, ec: 7.8, moisture: 26.0, temp: 27.0),
      ProbePreset.loam => (ph: 6.7, ec: 1.1, moisture: 34.0, temp: 24.0),
      ProbePreset.waterlogged => (
        ph: 6.2,
        ec: 1.8,
        moisture: 58.0,
        temp: 25.0,
      ),
      ProbePreset.dry => (ph: 7.8, ec: 3.2, moisture: 11.0, temp: 31.0),
    };

    double jitter(double value, double amount, double min, double max) {
      final noisy = value + (random.nextDouble() * 2 - 1) * amount;
      return double.parse(noisy.clamp(min, max).toStringAsFixed(1));
    }

    return SoilReading(
      id: 'soil-${DateTime.now().microsecondsSinceEpoch}',
      fieldId: fieldId,
      ph: jitter(base.ph, 0.12, 0, 14),
      ecDsPerM: jitter(base.ec, 0.25, 0, 20),
      moisturePct: jitter(base.moisture, 1.4, 0, 100),
      temperatureC: jitter(base.temp, 0.6, -10, 60),
      timestamp: DateTime.now(),
      source: SoilSource.simulated,
      preset: preset,
    );
  }
}
