import '../entities/soil_reading.dart';
import '../entities/soil_status.dart';

abstract final class SoilInterpreter {
  static SoilStatus classifyPh(double ph) {
    if (ph >= 6.0 && ph <= 7.5) return SoilStatus.good;
    if (ph >= 5.5 && ph <= 8.5) return SoilStatus.caution;
    return SoilStatus.poor;
  }

  static SoilStatus classifyEc(double ec) {
    if (ec <= 2) return SoilStatus.good;
    if (ec <= 4) return SoilStatus.caution;
    return SoilStatus.poor;
  }

  static SoilStatus classifyMoisture(double moisture) {
    if (moisture >= 25 && moisture <= 45) return SoilStatus.good;
    if (moisture >= 15 && moisture <= 60) return SoilStatus.caution;
    return SoilStatus.poor;
  }

  static SoilStatus statusFor(SoilReading reading, SoilMetric metric) {
    return switch (metric) {
      SoilMetric.ph => classifyPh(reading.ph),
      SoilMetric.ec => classifyEc(reading.ecDsPerM),
      SoilMetric.moisture => classifyMoisture(reading.moisturePct),
    };
  }

  static SoilStatus overall(SoilReading reading) {
    final statuses = [
      statusFor(reading, SoilMetric.ph),
      statusFor(reading, SoilMetric.ec),
      statusFor(reading, SoilMetric.moisture),
    ];
    if (statuses.contains(SoilStatus.poor)) return SoilStatus.poor;
    if (statuses.contains(SoilStatus.caution)) return SoilStatus.caution;
    return SoilStatus.good;
  }
}
