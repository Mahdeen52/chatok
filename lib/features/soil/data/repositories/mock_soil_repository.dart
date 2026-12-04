import '../../domain/entities/soil_reading.dart';
import '../../domain/repositories/soil_repository.dart';

class MockSoilRepository implements SoilRepository {
  MockSoilRepository() : _readings = _seed();

  final Map<String, List<SoilReading>> _readings;

  static Map<String, List<SoilReading>> _seed() {
    final now = DateTime.now();
    return {
      'field-north': [
        SoilReading(
          id: 'soil-north-1',
          fieldId: 'field-north',
          ph: 6.8,
          ecDsPerM: 1.2,
          moisturePct: 32,
          temperatureC: 24,
          timestamp: now.subtract(const Duration(days: 2, hours: 3)),
          source: SoilSource.simulated,
          preset: ProbePreset.loam,
        ),
      ],
      'field-coastal': [
        SoilReading(
          id: 'soil-coastal-1',
          fieldId: 'field-coastal',
          ph: 7.9,
          ecDsPerM: 6.4,
          moisturePct: 28,
          temperatureC: 26,
          timestamp: now.subtract(const Duration(days: 1, hours: 5)),
          source: SoilSource.simulated,
          preset: ProbePreset.saline,
        ),
      ],
      'field-garden': [
        SoilReading(
          id: 'soil-garden-1',
          fieldId: 'field-garden',
          ph: 6.5,
          ecDsPerM: 0.9,
          moisturePct: 35,
          temperatureC: 23,
          timestamp: now.subtract(const Duration(hours: 5)),
          source: SoilSource.simulated,
          preset: ProbePreset.loam,
        ),
      ],
    };
  }

  Future<void> _wait([int milliseconds = 280]) {
    return Future<void>.delayed(Duration(milliseconds: milliseconds));
  }

  @override
  Future<Map<String, List<SoilReading>>> allReadings() async {
    await _wait();
    return {
      for (final entry in _readings.entries)
        entry.key: List<SoilReading>.unmodifiable(entry.value),
    };
  }

  @override
  Future<SoilReading> addReading(SoilReading reading) async {
    await _wait(380);
    final list = _readings.putIfAbsent(reading.fieldId, () => []);
    list.insert(0, reading);
    return reading;
  }
}
