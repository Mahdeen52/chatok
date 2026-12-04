import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/status_chip.dart';
import '../domain/entities/crop.dart';
import '../domain/entities/crop_recommendation.dart';

String recommendationBandLabel(BuildContext context, RecommendationBand band) {
  final l10n = context.l10n;
  return switch (band) {
    RecommendationBand.goodFit => l10n.goodFit,
    RecommendationBand.marginal => l10n.marginal,
    RecommendationBand.risky => l10n.risky,
  };
}

StatusTone recommendationBandTone(RecommendationBand band) {
  return switch (band) {
    RecommendationBand.goodFit => StatusTone.good,
    RecommendationBand.marginal => StatusTone.caution,
    RecommendationBand.risky => StatusTone.danger,
  };
}

Color recommendationBandColor(RecommendationBand band) {
  return switch (band) {
    RecommendationBand.goodFit => AppColors.success,
    RecommendationBand.marginal => AppColors.warning,
    RecommendationBand.risky => AppColors.danger,
  };
}

String cropSeasonLabel(BuildContext context, CropSeason season) {
  final l10n = context.l10n;
  return switch (season) {
    CropSeason.rabi => l10n.seasonRabi,
    CropSeason.kharif => l10n.seasonKharif,
  };
}
