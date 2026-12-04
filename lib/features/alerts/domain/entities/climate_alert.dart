enum ClimateAlertType { heavyRain, drySpell, heatwave, waterlogging }

enum AlertSeverity { high, medium, low }

class ClimateAlert {
  const ClimateAlert({
    required this.id,
    required this.fieldId,
    required this.type,
    required this.severity,
    required this.start,
    required this.end,
    required this.metricValue,
  });

  final String id;
  final String fieldId;
  final ClimateAlertType type;
  final AlertSeverity severity;
  final DateTime start;
  final DateTime end;

  /// Millimetres, days or °C depending on [type].
  final double metricValue;

  int get hours => end.difference(start).inHours;
}
