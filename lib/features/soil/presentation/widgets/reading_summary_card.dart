import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/data_badge.dart';
import '../../../../core/widgets/status_chip.dart';
import '../../domain/entities/soil_reading.dart';
import '../../domain/entities/soil_status.dart';
import '../../domain/services/soil_interpreter.dart';
import '../soil_labels.dart';

class ReadingSummaryCard extends StatelessWidget {
  const ReadingSummaryCard({super.key, required this.reading});

  final SoilReading reading;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final overall = SoilInterpreter.overall(reading);
    final tone = soilStatusTone(overall);

    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.canopySoft,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.science_outlined,
                  size: 18,
                  color: AppColors.canopy,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.readingSummary,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    Text(
                      AppFormatters.timestamp(context, reading.timestamp),
                      style: const TextStyle(
                        fontSize: 9.5,
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              DataBadge(simulated: reading.isSimulated),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _MetricTile(
                  label: l10n.ph,
                  value: AppFormatters.number(context, reading.ph, digits: 1),
                  metric: SoilMetric.ph,
                  reading: reading,
                ),
              ),
              Expanded(
                child: _MetricTile(
                  label: '${l10n.ec} (dS/m)',
                  value: AppFormatters.number(
                    context,
                    reading.ecDsPerM,
                    digits: 1,
                  ),
                  metric: SoilMetric.ec,
                  reading: reading,
                ),
              ),
              Expanded(
                child: _MetricTile(
                  label: l10n.moisture,
                  value: AppFormatters.percent(context, reading.moisturePct),
                  metric: SoilMetric.moisture,
                  reading: reading,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 9),
          Row(
            children: [
              const Icon(
                Icons.thermostat_rounded,
                size: 13,
                color: AppColors.inkFaint,
              ),
              const SizedBox(width: 5),
              Text(
                l10n.soilTemperature,
                style: const TextStyle(
                  fontSize: 10.5,
                  color: AppColors.inkMuted,
                ),
              ),
              const Spacer(),
              Text(
                AppFormatters.temperature(context, reading.temperatureC),
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: tone.background.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(AppRadius.sm),
              border: Border.all(color: tone.foreground.withValues(alpha: 0.14)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(tone.icon, size: 15, color: tone.foreground),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    soilInterpretationLabel(context, overall),
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.45,
                      color: tone.foreground,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.metric,
    required this.reading,
  });

  final String label;
  final String value;
  final SoilMetric metric;
  final SoilReading reading;

  @override
  Widget build(BuildContext context) {
    final status = SoilInterpreter.statusFor(reading, metric);
    final tone = soilStatusTone(status);
    return Padding(
      padding: const EdgeInsets.only(right: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 9,
              color: AppColors.inkMuted,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 3),
          Row(
            children: [
              Container(
                width: 5,
                height: 5,
                decoration: BoxDecoration(
                  color: tone.foreground,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 3),
              Expanded(
                child: Text(
                  soilMetricStatusLabel(context, metric, status),
                  maxLines: 2,
                  style: TextStyle(
                    fontSize: 8.5,
                    height: 1.2,
                    color: tone.foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
