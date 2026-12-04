import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../fields/presentation/providers/fields_providers.dart';
import '../../../soil/presentation/providers/soil_providers.dart';
import '../../../weather/presentation/providers/weather_providers.dart';
import '../../data/repositories/mock_crop_repository.dart';
import '../../data/services/mock_explanation_service.dart';
import '../../domain/entities/crop.dart';
import '../../domain/entities/crop_recommendation.dart';
import '../../domain/repositories/crop_repository.dart';
import '../../domain/services/explanation_service.dart';
import '../../domain/services/rank_crops.dart';
import '../../domain/services/suitability_engine.dart';

final cropRepositoryProvider = Provider<CropRepository>(
  (ref) => const MockCropRepository(),
);

final cropsProvider = Provider<List<Crop>>((ref) {
  return ref.watch(cropRepositoryProvider).allCrops();
});

final rankCropsProvider = Provider<RankCrops>(
  (ref) => const RankCrops(SuitabilityEngine()),
);

final explanationServiceProvider = Provider<ExplanationService>(
  (ref) => const MockExplanationService(),
);

final fieldRecommendationsProvider =
    Provider.family<List<CropRecommendation>, String>((ref, fieldId) {
      final field = ref.watch(fieldByIdProvider(fieldId));
      final reading = ref.watch(latestSoilReadingProvider(fieldId));
      if (field == null || reading == null) return const [];

      final forecast = ref.watch(
        weatherForecastProvider((
          fieldId: field.id,
          locationLabel: field.locationLabel,
        )),
      );
      final crops = ref.watch(cropsProvider);
      return ref.watch(rankCropsProvider)(
        crops: crops,
        reading: reading,
        forecast: forecast,
        now: DateTime.now(),
      );
    });

final cropByIdProvider = Provider.family<Crop?, String>((ref, cropId) {
  final crops = ref.watch(cropsProvider);
  for (final crop in crops) {
    if (crop.id == cropId) return crop;
  }
  return null;
});

final cropRecommendationProvider =
    Provider.family<CropRecommendation?, ({String fieldId, String cropId})>((
      ref,
      request,
    ) {
      final recommendations = ref.watch(
        fieldRecommendationsProvider(request.fieldId),
      );
      for (final recommendation in recommendations) {
        if (recommendation.crop.id == request.cropId) return recommendation;
      }
      return null;
    });
