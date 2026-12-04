import '../../../soil/domain/entities/soil_reading.dart';
import '../../../weather/domain/entities/weather_forecast.dart';
import '../entities/crop.dart';
import '../entities/crop_recommendation.dart';
import '../entities/scenario.dart';
import 'suitability_engine.dart';

class RankCrops {
  const RankCrops(this._engine);

  final SuitabilityEngine _engine;

  List<CropRecommendation> call({
    required List<Crop> crops,
    required SoilReading reading,
    required WeatherForecast forecast,
    required DateTime now,
    ScenarioOverrides overrides = const ScenarioOverrides(),
  }) {
    return _engine.rank(
      crops: crops,
      reading: reading,
      forecast: forecast,
      now: now,
      overrides: overrides,
    );
  }
}
