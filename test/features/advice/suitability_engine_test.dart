import 'package:chatok/features/advice/data/repositories/mock_crop_repository.dart';
import 'package:chatok/features/advice/domain/entities/crop_recommendation.dart';
import 'package:chatok/features/advice/domain/services/suitability_engine.dart';
import 'package:chatok/features/soil/domain/entities/soil_reading.dart';
import 'package:chatok/features/weather/data/repositories/mock_weather_repository.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const engine = SuitabilityEngine();
  final crops = const MockCropRepository().allCrops();
  const weather = MockWeatherRepository();
  final now = DateTime(2026, 12, 4);

  SoilReading reading({
    required double ph,
    required double ec,
    required double moisture,
    required double temperature,
  }) {
    return SoilReading(
      id: 'reading-test',
      fieldId: 'field-north',
      ph: ph,
      ecDsPerM: ec,
      moisturePct: moisture,
      temperatureC: temperature,
      timestamp: now,
      source: SoilSource.simulated,
      preset: ProbePreset.loam,
    );
  }

  test('loam ranks in-season crops and excludes off-season crops', () {
    final recommendations = engine.rank(
      crops: crops,
      reading: reading(ph: 6.8, ec: 1.2, moisture: 32, temperature: 24),
      forecast: weather.forecastFor(
        fieldId: 'field-north',
        locationLabel: 'Savar',
      ),
      now: now,
    );

    expect(recommendations, hasLength(8));
    expect(
      recommendations.any((item) => item.crop.id == 'crop-mung'),
      isFalse,
    );
    expect(recommendations.first.score, greaterThanOrEqualTo(70));
    for (var i = 0; i < recommendations.length - 1; i++) {
      expect(
        recommendations[i].score,
        greaterThanOrEqualTo(recommendations[i + 1].score),
      );
    }
    expect(
      recommendations.first.factors.any(
        (factor) =>
            factor.impact == FactorImpact.positive &&
            factor.message.en.contains('pH'),
      ),
      isTrue,
    );
  });

  test('saline soil favours salt-tolerant sunflower and lowers rice', () {
    final recommendations = engine.rank(
      crops: crops,
      reading: reading(ph: 8.1, ec: 7.8, moisture: 26, temperature: 27),
      forecast: weather.forecastFor(
        fieldId: 'field-coastal',
        locationLabel: 'Khulna',
      ),
      now: now,
    );

    final rice = recommendations.firstWhere(
      (item) => item.crop.id == 'crop-rice',
    );

    expect(recommendations.first.crop.id, 'crop-sunflower');
    expect(rice.score, lessThan(45));
    expect(rice.band, RecommendationBand.risky);
    expect(
      rice.factors.any(
        (factor) =>
            factor.impact == FactorImpact.negative &&
            factor.message.en.contains('Salinity'),
      ),
      isTrue,
    );
    expect(recommendations.first.score, greaterThan(rice.score));
  });

  test('waterlogged soil favours rice over dryland crops', () {
    final recommendations = engine.rank(
      crops: crops,
      reading: reading(ph: 6.2, ec: 1.8, moisture: 58, temperature: 25),
      forecast: weather.forecastFor(
        fieldId: 'field-north',
        locationLabel: 'Savar',
      ),
      now: now,
    );

    expect(recommendations.first.crop.id, 'crop-rice');
  });

  test('dry-spell reading pushes rice down and sunflower up', () {
    final recommendations = engine.rank(
      crops: crops,
      reading: reading(ph: 7.8, ec: 3.2, moisture: 11, temperature: 31),
      forecast: weather.forecastFor(
        fieldId: 'field-north',
        locationLabel: 'Savar',
      ),
      now: now,
    );

    final rice = recommendations.firstWhere(
      (item) => item.crop.id == 'crop-rice',
    );
    expect(recommendations.first.crop.id, 'crop-sunflower');
    expect(rice.score, lessThan(45));
  });
}
