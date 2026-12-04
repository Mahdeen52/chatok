import '../../../../core/l10n/bilingual_text.dart';
import 'crop.dart';

enum RecommendationBand { goodFit, marginal, risky }

enum FactorImpact { positive, negative, info }

class ScoreFactor {
  const ScoreFactor({
    required this.message,
    required this.impact,
    this.points = 0,
  });

  final BilingualText message;
  final FactorImpact impact;
  final int points;
}

class CropRecommendation {
  const CropRecommendation({
    required this.crop,
    required this.score,
    required this.factors,
  });

  final Crop crop;
  final int score;
  final List<ScoreFactor> factors;

  RecommendationBand get band {
    if (score >= 70) return RecommendationBand.goodFit;
    if (score >= 45) return RecommendationBand.marginal;
    return RecommendationBand.risky;
  }

  ScoreFactor? get strongestConcern {
    ScoreFactor? concern;
    for (final factor in factors) {
      if (factor.impact == FactorImpact.negative) {
        if (concern == null || factor.points < concern.points) {
          concern = factor;
        }
      }
    }
    return concern;
  }

  ScoreFactor? get strongestStrength {
    for (final factor in factors) {
      if (factor.impact == FactorImpact.positive) return factor;
    }
    return null;
  }
}
