import '../../../soil/domain/entities/soil_reading.dart';
import '../../../weather/domain/entities/weather_forecast.dart';
import '../entities/crop_recommendation.dart';

abstract interface class ExplanationService {
  Future<String> explain({
    required String fieldName,
    required SoilReading reading,
    required WeatherForecast forecast,
    required List<CropRecommendation> recommendations,
    required String languageCode,
  });
}
