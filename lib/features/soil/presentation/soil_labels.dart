import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/status_chip.dart';
import '../domain/entities/soil_reading.dart';
import '../domain/entities/soil_status.dart';

String soilStatusLabel(BuildContext context, SoilStatus status) {
  final l10n = context.l10n;
  return switch (status) {
    SoilStatus.good => l10n.good,
    SoilStatus.caution => l10n.caution,
    SoilStatus.poor => l10n.poor,
  };
}

String soilMetricStatusLabel(
  BuildContext context,
  SoilMetric metric,
  SoilStatus status,
) {
  final l10n = context.l10n;
  return switch (metric) {
    SoilMetric.ph => switch (status) {
      SoilStatus.good => l10n.phGood,
      SoilStatus.caution => l10n.phCaution,
      SoilStatus.poor => l10n.phPoor,
    },
    SoilMetric.ec => switch (status) {
      SoilStatus.good => l10n.ecGood,
      SoilStatus.caution => l10n.ecCaution,
      SoilStatus.poor => l10n.ecPoor,
    },
    SoilMetric.moisture => switch (status) {
      SoilStatus.good => l10n.moistureGood,
      SoilStatus.caution => l10n.moistureCaution,
      SoilStatus.poor => l10n.moisturePoor,
    },
  };
}

String soilInterpretationLabel(BuildContext context, SoilStatus status) {
  final l10n = context.l10n;
  return switch (status) {
    SoilStatus.good => l10n.interpretationGood,
    SoilStatus.caution => l10n.interpretationCaution,
    SoilStatus.poor => l10n.interpretationPoor,
  };
}

StatusTone soilStatusTone(SoilStatus status) {
  return switch (status) {
    SoilStatus.good => StatusTone.good,
    SoilStatus.caution => StatusTone.caution,
    SoilStatus.poor => StatusTone.danger,
  };
}

IconData soilMetricIcon(SoilMetric metric) {
  return switch (metric) {
    SoilMetric.ph => Icons.science_outlined,
    SoilMetric.ec => Icons.grain_rounded,
    SoilMetric.moisture => Icons.water_drop_outlined,
  };
}

String probePresetLabel(BuildContext context, ProbePreset preset) {
  final l10n = context.l10n;
  return switch (preset) {
    ProbePreset.saline => l10n.presetSaline,
    ProbePreset.loam => l10n.presetLoam,
    ProbePreset.waterlogged => l10n.presetWaterlogged,
    ProbePreset.dry => l10n.presetDry,
  };
}

IconData probePresetIcon(ProbePreset preset) {
  return switch (preset) {
    ProbePreset.saline => Icons.waves_rounded,
    ProbePreset.loam => Icons.grass_rounded,
    ProbePreset.waterlogged => Icons.water_rounded,
    ProbePreset.dry => Icons.wb_sunny_rounded,
  };
}

Color probePresetColor(ProbePreset preset) {
  return switch (preset) {
    ProbePreset.saline => AppColors.water,
    ProbePreset.loam => AppColors.canopy,
    ProbePreset.waterlogged => AppColors.info,
    ProbePreset.dry => AppColors.sun,
  };
}
