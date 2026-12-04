import 'package:chatok/features/soil/data/datasources/simulated_probe.dart';
import 'package:chatok/features/soil/domain/entities/soil_reading.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const probe = SimulatedProbe();

  test('every preset stays within the documented sensor ranges', () {
    for (final preset in ProbePreset.values) {
      final reading = probe.read(fieldId: 'field-north', preset: preset);
      expect(reading.fieldId, 'field-north');
      expect(reading.source, SoilSource.simulated);
      expect(reading.isSimulated, isTrue);
      expect(reading.preset, preset);
      expect(reading.ph, inInclusiveRange(0, 14));
      expect(reading.ecDsPerM, inInclusiveRange(0, 20));
      expect(reading.moisturePct, inInclusiveRange(0, 100));
      expect(reading.temperatureC, inInclusiveRange(-10, 60));
      expect(
        reading.timestamp.difference(DateTime.now()).inSeconds.abs(),
        lessThan(2),
      );
    }
  });

  test('presets produce clearly different conditions', () {
    final waterlogged = probe.read(
      fieldId: 'field-north',
      preset: ProbePreset.waterlogged,
    );
    final dry = probe.read(fieldId: 'field-north', preset: ProbePreset.dry);

    expect(waterlogged.moisturePct, greaterThan(50));
    expect(dry.moisturePct, lessThan(15));
    expect(dry.ecDsPerM, greaterThan(waterlogged.ecDsPerM));
  });
}
