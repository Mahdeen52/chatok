import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/info_banner.dart';
import '../../../../core/widgets/round_icon_button.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../core/widgets/status_chip.dart';
import '../../../advice/domain/entities/crop_recommendation.dart';
import '../../../advice/domain/entities/scenario.dart';
import '../../../advice/presentation/advice_labels.dart';
import '../../../advice/presentation/providers/advice_providers.dart';
import '../../../fields/domain/entities/field.dart';
import '../../../fields/presentation/providers/fields_providers.dart';
import '../../../fields/presentation/widgets/field_pill_switcher.dart';
import '../../../soil/presentation/providers/soil_providers.dart';
import '../../../weather/presentation/providers/weather_providers.dart';

class WhatIfPage extends ConsumerStatefulWidget {
  const WhatIfPage({super.key});

  @override
  ConsumerState<WhatIfPage> createState() => _WhatIfPageState();
}

class _WhatIfPageState extends ConsumerState<WhatIfPage> {
  double _rainfallDelta = 0;
  double _temperatureDelta = 0;
  double? _salinity;

  void _back() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/more');
    }
  }

  void _reset() {
    setState(() {
      _rainfallDelta = 0;
      _temperatureDelta = 0;
      _salinity = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fieldsAsync = ref.watch(fieldsProvider);
    final fields = fieldsAsync.value ?? const <Field>[];
    final field = ref.watch(selectedFieldProvider);
    final reading = field == null
        ? null
        : ref.watch(latestSoilReadingProvider(field.id));

    if (fieldsAsync.isLoading) {
      return const Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Center(
            child: CircularProgressIndicator(
              strokeWidth: 2.4,
              color: AppColors.canopy,
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.arrow_back_rounded,
                    tooltip: l10n.back,
                    onPressed: _back,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.whatIfTitle,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        Text(
                          l10n.whatIfSubtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(fontSize: 10.5),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: fields.isEmpty || field == null
                  ? Center(
                      child: EmptyState(
                        icon: Icons.landscape_outlined,
                        title: l10n.noFieldsTitle,
                        message: l10n.noFieldsBody,
                        action: AppButton(
                          label: l10n.addFirstField,
                          icon: Icons.add_rounded,
                          expand: false,
                          onPressed: () => context.push('/fields/new'),
                        ),
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                      children: [
                        FieldPillSwitcher(
                          fields: fields,
                          selectedId: field.id,
                          onSelect: (fieldId) {
                            ref
                                .read(selectedFieldIdProvider.notifier)
                                .select(fieldId);
                            _reset();
                          },
                        ),
                        const SizedBox(height: 16),
                        if (reading == null)
                          EmptyState(
                            icon: Icons.science_outlined,
                            title: l10n.noReading,
                            message: l10n.soilTestSubtitle,
                            action: AppButton(
                              label: l10n.testSoil,
                              icon: Icons.science_outlined,
                              expand: false,
                              onPressed: () =>
                                  context.push('/fields/${field.id}/soil'),
                            ),
                          )
                        else ...[
                          _ScenarioCard(
                            readingPh: reading.ph,
                            readingEc: reading.ecDsPerM,
                            rainfallDelta: _rainfallDelta,
                            temperatureDelta: _temperatureDelta,
                            salinity: (_salinity ?? reading.ecDsPerM)
                                .clamp(0, 12)
                                .toDouble(),
                            onRainfall: (value) =>
                                setState(() => _rainfallDelta = value),
                            onTemperature: (value) =>
                                setState(() => _temperatureDelta = value),
                            onSalinity: (value) =>
                                setState(() => _salinity = value),
                            onReset: _reset,
                          ),
                          const SizedBox(height: 18),
                          _ScenarioResults(
                            fieldId: field.id,
                            rainfallDelta: _rainfallDelta,
                            temperatureDelta: _temperatureDelta,
                            salinityEc: _salinity,
                          ),
                          const SizedBox(height: 14),
                          InfoBanner(
                            message: l10n.whatIfNote,
                            tone: StatusTone.caution,
                            icon: Icons.info_outline_rounded,
                          ),
                        ],
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScenarioCard extends StatelessWidget {
  const _ScenarioCard({
    required this.readingPh,
    required this.readingEc,
    required this.rainfallDelta,
    required this.temperatureDelta,
    required this.salinity,
    required this.onRainfall,
    required this.onTemperature,
    required this.onSalinity,
    required this.onReset,
  });

  final double readingPh;
  final double readingEc;
  final double rainfallDelta;
  final double temperatureDelta;
  final double salinity;
  final ValueChanged<double> onRainfall;
  final ValueChanged<double> onTemperature;
  final ValueChanged<double> onSalinity;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final rainfallLabel = rainfallDelta == 0
        ? '±0 mm'
        : '${rainfallDelta > 0 ? '+' : ''}'
              '${AppFormatters.number(context, rainfallDelta, digits: 0)} mm';
    final temperatureLabel = temperatureDelta == 0
        ? '±0°C'
        : '${temperatureDelta > 0 ? '+' : ''}'
              '${AppFormatters.number(context, temperatureDelta, digits: 0)}°C';

    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.waterSoft,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.tune_rounded,
                  size: 17,
                  color: AppColors.water,
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  l10n.scenarioNow,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              TextButton(
                onPressed: onReset,
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  textStyle: const TextStyle(
                    fontFamily: 'HindSiliguri',
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                child: Text(l10n.resetScenario),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(
                Icons.science_outlined,
                size: 12,
                color: AppColors.inkFaint,
              ),
              const SizedBox(width: 4),
              Text(
                '${l10n.baseline}: pH '
                '${AppFormatters.number(context, readingPh, digits: 1)}',
                style: const TextStyle(
                  fontSize: 9,
                  color: AppColors.inkFaint,
                ),
              ),
              const Spacer(),
              Text(
                'EC ${AppFormatters.number(context, readingEc, digits: 1)} dS/m',
                style: const TextStyle(
                  fontSize: 9,
                  color: AppColors.inkFaint,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _ScenarioSlider(
            label: l10n.rainfallChange,
            valueLabel: rainfallLabel,
            icon: Icons.water_drop_outlined,
            color: AppColors.water,
            value: rainfallDelta,
            min: -50,
            max: 100,
            divisions: 15,
            onChanged: onRainfall,
          ),
          const SizedBox(height: 4),
          _ScenarioSlider(
            label: l10n.temperatureChange,
            valueLabel: temperatureLabel,
            icon: Icons.thermostat_rounded,
            color: AppColors.sun,
            value: temperatureDelta,
            min: -5,
            max: 6,
            divisions: 11,
            onChanged: onTemperature,
          ),
          const SizedBox(height: 4),
          _ScenarioSlider(
            label: l10n.salinityLevel,
            valueLabel:
                '${AppFormatters.number(context, salinity, digits: 1)} dS/m',
            icon: Icons.grain_rounded,
            color: AppColors.soil,
            value: salinity,
            min: 0,
            max: 12,
            divisions: 24,
            onChanged: onSalinity,
          ),
        ],
      ),
    );
  }
}

class _ScenarioSlider extends StatelessWidget {
  const _ScenarioSlider({
    required this.label,
    required this.valueLabel,
    required this.icon,
    required this.color,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final String label;
  final String valueLabel;
  final IconData icon;
  final Color color;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 5),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.inkMuted,
                ),
              ),
            ),
            Text(
              valueLabel,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 4,
            activeTrackColor: color,
            inactiveTrackColor: AppColors.lineSoft,
            thumbColor: color,
            overlayColor: color.withValues(alpha: 0.12),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
            tickMarkShape: SliderTickMarkShape.noTickMark,
          ),
          child: Slider(
            value: value.clamp(min, max).toDouble(),
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

class _ScenarioResults extends ConsumerWidget {
  const _ScenarioResults({
    required this.fieldId,
    required this.rainfallDelta,
    required this.temperatureDelta,
    required this.salinityEc,
  });

  final String fieldId;
  final double rainfallDelta;
  final double temperatureDelta;
  final double? salinityEc;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final field = ref.watch(fieldByIdProvider(fieldId));
    final reading = ref.watch(latestSoilReadingProvider(fieldId));
    final baseline = ref.watch(fieldRecommendationsProvider(fieldId));
    if (field == null || reading == null) return const SizedBox.shrink();

    final forecast = ref.watch(
      weatherForecastProvider((
        fieldId: field.id,
        locationLabel: field.locationLabel,
      )),
    );
    final scenario = ref.watch(rankCropsProvider)(
      crops: ref.watch(cropsProvider),
      reading: reading,
      forecast: forecast,
      now: DateTime.now(),
      overrides: ScenarioOverrides(
        rainfallDeltaMm: rainfallDelta,
        temperatureDeltaC: temperatureDelta,
        salinityEc: salinityEc,
      ),
    );

    final baselineRanks = <String, int>{};
    final baselineScores = <String, int>{};
    for (var i = 0; i < baseline.length; i++) {
      baselineRanks[baseline[i].crop.id] = i;
      baselineScores[baseline[i].crop.id] = baseline[i].score;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: l10n.rankingShift,
          subtitle: l10n.currentRanking,
        ),
        const SizedBox(height: 10),
        for (var i = 0; i < scenario.length.clamp(0, 5); i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 9),
            child: _ShiftCard(
              recommendation: scenario[i],
              rank: i + 1,
              baselineRank: baselineRanks[scenario[i].crop.id],
              baselineScore: baselineScores[scenario[i].crop.id] ?? 0,
            ),
          ),
      ],
    );
  }
}

class _ShiftCard extends StatelessWidget {
  const _ShiftCard({
    required this.recommendation,
    required this.rank,
    required this.baselineRank,
    required this.baselineScore,
  });

  final CropRecommendation recommendation;
  final int rank;
  final int? baselineRank;
  final int baselineScore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final movement = baselineRank == null ? 0 : baselineRank! - (rank - 1);
    final tone = movement > 0
        ? StatusTone.good
        : movement < 0
        ? StatusTone.danger
        : StatusTone.neutral;
    final movementLabel = movement > 0
        ? l10n.movedUp(movement)
        : movement < 0
        ? l10n.movedDown(movement.abs())
        : l10n.unchanged;
    final movementIcon = movement > 0
        ? Icons.arrow_upward_rounded
        : movement < 0
        ? Icons.arrow_downward_rounded
        : Icons.remove_rounded;

    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Container(
            width: 27,
            height: 27,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: rank == 1 ? AppColors.canopy : AppColors.surfaceAlt,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              AppFormatters.number(context, rank),
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: rank == 1 ? Colors.white : AppColors.inkMuted,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recommendation.crop.name.localized(context),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      AppFormatters.number(context, baselineScore),
                      style: const TextStyle(
                        fontSize: 9.5,
                        color: AppColors.inkFaint,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 3),
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        size: 10,
                        color: AppColors.inkFaint,
                      ),
                    ),
                    Text(
                      AppFormatters.number(context, recommendation.score),
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: recommendationBandColor(
                          recommendation.band,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      l10n.matchScore,
                      style: const TextStyle(
                        fontSize: 8.5,
                        color: AppColors.inkFaint,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          StatusChip(
            label: movementLabel,
            tone: tone,
            icon: movementIcon,
            dense: true,
          ),
        ],
      ),
    );
  }
}
