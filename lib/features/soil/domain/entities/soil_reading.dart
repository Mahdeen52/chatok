enum SoilSource { simulated, manual }

enum ProbePreset { saline, loam, waterlogged, dry }

class SoilReading {
  const SoilReading({
    required this.id,
    required this.fieldId,
    required this.ph,
    required this.ecDsPerM,
    required this.moisturePct,
    required this.temperatureC,
    required this.timestamp,
    required this.source,
    this.preset,
  });

  final String id;
  final String fieldId;
  final double ph;
  final double ecDsPerM;
  final double moisturePct;
  final double temperatureC;
  final DateTime timestamp;
  final SoilSource source;
  final ProbePreset? preset;

  bool get isSimulated => source == SoilSource.simulated;
}
