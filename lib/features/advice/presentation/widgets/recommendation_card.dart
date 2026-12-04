import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/status_chip.dart';
import '../../domain/entities/crop_recommendation.dart';
import '../advice_labels.dart';

class RecommendationCard extends StatelessWidget {
  const RecommendationCard({
    super.key,
    required this.recommendation,
    required this.rank,
    required this.onTap,
  });

  final CropRecommendation recommendation;
  final int rank;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final crop = recommendation.crop;
    final band = recommendation.band;
    final color = recommendationBandColor(band);
    final factor =
        recommendation.strongestStrength ?? recommendation.strongestConcern;

    return AppCard(
      padding: const EdgeInsets.all(13),
      onTap: onTap,
      boxShadow: [
        BoxShadow(
          color: AppColors.ink.withValues(alpha: 0.04),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ],
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 29,
            height: 29,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: rank == 1 ? AppColors.canopy : AppColors.surfaceAlt,
              borderRadius: BorderRadius.circular(9),
              border: Border.all(
                color: rank == 1 ? AppColors.canopy : AppColors.line,
              ),
            ),
            child: Text(
              AppFormatters.number(context, rank),
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: rank == 1 ? Colors.white : AppColors.inkMuted,
              ),
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        crop.name.localized(context),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    StatusChip(
                      label: recommendationBandLabel(context, band),
                      tone: recommendationBandTone(band),
                      dense: true,
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${crop.category.localized(context)} · '
                  '${AppFormatters.days(context, crop.durationDays)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.inkMuted,
                  ),
                ),
                const SizedBox(height: 9),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: LinearProgressIndicator(
                          value: recommendation.score / 100,
                          minHeight: 6,
                          backgroundColor: AppColors.lineSoft,
                          valueColor: AlwaysStoppedAnimation(color),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      AppFormatters.number(context, recommendation.score),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: color,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    const Icon(
                      Icons.event_outlined,
                      size: 12,
                      color: AppColors.inkFaint,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        crop.plantingWindow.localized(context),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppColors.inkMuted,
                        ),
                      ),
                    ),
                    Text(
                      l10n.matchScore,
                      style: const TextStyle(
                        fontSize: 8.5,
                        color: AppColors.inkFaint,
                      ),
                    ),
                  ],
                ),
                if (factor != null) ...[
                  const SizedBox(height: 6),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        factor.impact == FactorImpact.negative
                            ? Icons.warning_amber_rounded
                            : Icons.check_circle_outline_rounded,
                        size: 13,
                        color: factor.impact == FactorImpact.negative
                            ? AppColors.warning
                            : AppColors.success,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          factor.message.localized(context),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 10,
                            height: 1.35,
                            color: AppColors.inkMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 2),
          const Padding(
            padding: EdgeInsets.only(top: 4),
            child: Icon(
              Icons.chevron_right_rounded,
              size: 18,
              color: AppColors.inkFaint,
            ),
          ),
        ],
      ),
    );
  }
}
