import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/weather_forecast.dart';
import '../weather_labels.dart';

class ForecastCard extends StatelessWidget {
  const ForecastCard({super.key, required this.forecast});

  final WeatherForecast forecast;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppCard(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.calendar_month_outlined,
                size: 16,
                color: AppColors.canopy,
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  l10n.sevenDayForecast,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              Text(
                l10n.weatherSource,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 8.5,
                  letterSpacing: 0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (var i = 0; i < forecast.days.length; i++)
                Expanded(
                  child: _ForecastDay(
                    day: forecast.days[i],
                    index: i,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ForecastDay extends StatelessWidget {
  const _ForecastDay({required this.day, required this.index});

  final WeatherDay day;
  final int index;

  @override
  Widget build(BuildContext context) {
    final label = index == 0
        ? context.l10n.today
        : AppFormatters.weekday(context, day.date);
    final color = weatherConditionColor(day.condition);
    return Column(
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w600,
            color: AppColors.inkMuted,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Icon(weatherConditionIcon(day.condition), size: 16, color: color),
        ),
        const SizedBox(height: 6),
        Text(
          '${AppFormatters.number(context, day.maxC)}°',
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          day.rainfallMm >= 1
              ? AppFormatters.millimeters(context, day.rainfallMm)
              : '—',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 8,
            color: day.rainfallMm >= 1
                ? AppColors.water
                : AppColors.inkFaint,
          ),
        ),
      ],
    );
  }
}
