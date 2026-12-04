import '../../../../core/l10n/bilingual_text.dart';

enum CropSeason { rabi, kharif }

class CropRequirements {
  const CropRequirements({
    required this.phMin,
    required this.phMax,
    required this.ecMax,
    required this.moistureMin,
    required this.moistureMax,
    required this.temperatureMin,
    required this.temperatureMax,
    required this.rainfallMin,
    required this.rainfallMax,
    required this.droughtSensitivity,
    required this.floodSensitivity,
    required this.sourceRef,
  });

  final double phMin;
  final double phMax;
  final double ecMax;
  final double moistureMin;
  final double moistureMax;
  final double temperatureMin;
  final double temperatureMax;
  final double rainfallMin;
  final double rainfallMax;
  final double droughtSensitivity;
  final double floodSensitivity;
  final String sourceRef;
}

class MoneyRange {
  const MoneyRange({
    required this.low,
    required this.likely,
    required this.high,
  });

  final int low;
  final int likely;
  final int high;
}

class CropEconomics {
  const CropEconomics({
    required this.costPerDecimal,
    required this.incomePerDecimal,
    required this.sourceRef,
  });

  final MoneyRange costPerDecimal;
  final MoneyRange incomePerDecimal;
  final String sourceRef;

  int get likelyProfitPerDecimal =>
      incomePerDecimal.likely - costPerDecimal.likely;
}

class CropVariety {
  const CropVariety({required this.name, required this.trait});

  final BilingualText name;
  final BilingualText trait;
}

class Crop {
  const Crop({
    required this.id,
    required this.name,
    required this.category,
    required this.season,
    required this.plantingWindow,
    required this.plantingMonths,
    required this.durationDays,
    required this.requirements,
    required this.varieties,
    required this.economics,
  });

  final String id;
  final BilingualText name;
  final BilingualText category;
  final CropSeason season;
  final BilingualText plantingWindow;
  final Set<int> plantingMonths;
  final int durationDays;
  final CropRequirements requirements;
  final List<CropVariety> varieties;
  final CropEconomics economics;

  bool inWindow(DateTime date) => plantingMonths.contains(date.month);
}
