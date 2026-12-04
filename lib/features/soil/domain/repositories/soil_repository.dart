import '../entities/soil_reading.dart';

abstract interface class SoilRepository {
  Future<Map<String, List<SoilReading>>> allReadings();

  Future<SoilReading> addReading(SoilReading reading);
}
