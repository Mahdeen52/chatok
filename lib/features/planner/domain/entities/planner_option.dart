import '../../../../core/l10n/bilingual_text.dart';
import '../../../fields/domain/entities/field.dart';
import '../../../advice/domain/entities/crop.dart';

class PlannerInput {
  const PlannerInput({
    required this.areaHectares,
    required this.budget,
    required this.water,
    required this.now,
  });

  final double areaHectares;
  final int budget;
  final WaterSource water;
  final DateTime now;

  double get areaDecimals => areaHectares * 247.105;
}

class PlannerOption {
  const PlannerOption({
    required this.crop,
    required this.fitScore,
    required this.costLow,
    required this.costLikely,
    required this.costHigh,
    required this.incomeLow,
    required this.incomeLikely,
    required this.incomeHigh,
    required this.climateRisk,
  });

  final Crop crop;
  final int fitScore;
  final int costLow;
  final int costLikely;
  final int costHigh;
  final int incomeLow;
  final int incomeLikely;
  final int incomeHigh;
  final BilingualText climateRisk;

  int get likelyProfit => incomeLikely - costLikely;
  int get daysToHarvest => crop.durationDays;
}
