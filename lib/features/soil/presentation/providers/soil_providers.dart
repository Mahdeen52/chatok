import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/mock_soil_repository.dart';
import '../../domain/entities/soil_reading.dart';
import '../../domain/repositories/soil_repository.dart';

final soilRepositoryProvider = Provider<SoilRepository>(
  (ref) => MockSoilRepository(),
);

final soilReadingsProvider =
    AsyncNotifierProvider<SoilReadingsController, Map<String, List<SoilReading>>>(
      SoilReadingsController.new,
    );

class SoilReadingsController
    extends AsyncNotifier<Map<String, List<SoilReading>>> {
  @override
  Future<Map<String, List<SoilReading>>> build() {
    return ref.watch(soilRepositoryProvider).allReadings();
  }

  Future<SoilReading> addReading(SoilReading reading) async {
    final saved = await ref.read(soilRepositoryProvider).addReading(reading);
    final current = state.value ?? const <String, List<SoilReading>>{};
    final updated = <String, List<SoilReading>>{
      ...current,
      reading.fieldId: [saved, ...?current[reading.fieldId]],
    };
    state = AsyncData(updated);
    return saved;
  }
}

final latestSoilReadingProvider = Provider.family<SoilReading?, String>((
  ref,
  fieldId,
) {
  final readings = ref.watch(soilReadingsProvider).value ?? const {};
  final list = readings[fieldId];
  if (list == null || list.isEmpty) return null;
  return list.first;
});

final soilReadingHistoryProvider =
    Provider.family<List<SoilReading>, String>((ref, fieldId) {
      final readings = ref.watch(soilReadingsProvider).value ?? const {};
      return readings[fieldId] ?? const [];
    });
