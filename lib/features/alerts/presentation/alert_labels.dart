import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/status_chip.dart';
import '../domain/entities/climate_alert.dart';

String alertTypeLabel(BuildContext context, ClimateAlertType type) {
  final l10n = context.l10n;
  return switch (type) {
    ClimateAlertType.heavyRain => l10n.alertHeavyRain,
    ClimateAlertType.drySpell => l10n.alertDrySpell,
    ClimateAlertType.heatwave => l10n.alertHeat,
    ClimateAlertType.waterlogging => l10n.alertWaterlogging,
  };
}

IconData alertTypeIcon(ClimateAlertType type) {
  return switch (type) {
    ClimateAlertType.heavyRain => Icons.umbrella_outlined,
    ClimateAlertType.drySpell => Icons.wb_sunny_outlined,
    ClimateAlertType.heatwave => Icons.thermostat_rounded,
    ClimateAlertType.waterlogging => Icons.water_rounded,
  };
}

Color alertTypeColor(ClimateAlertType type) {
  return switch (type) {
    ClimateAlertType.heavyRain => AppColors.water,
    ClimateAlertType.drySpell => AppColors.sun,
    ClimateAlertType.heatwave => AppColors.danger,
    ClimateAlertType.waterlogging => AppColors.info,
  };
}

String alertSeverityLabel(BuildContext context, AlertSeverity severity) {
  final l10n = context.l10n;
  return switch (severity) {
    AlertSeverity.high => l10n.high,
    AlertSeverity.medium => l10n.medium,
    AlertSeverity.low => l10n.low,
  };
}

StatusTone alertSeverityTone(AlertSeverity severity) {
  return switch (severity) {
    AlertSeverity.high => StatusTone.danger,
    AlertSeverity.medium => StatusTone.caution,
    AlertSeverity.low => StatusTone.info,
  };
}

String alertDescription(BuildContext context, ClimateAlert alert) {
  final l10n = context.l10n;
  return switch (alert.type) {
    ClimateAlertType.heavyRain => l10n.alertHeavyRainBody(
      alert.metricValue.round(),
      alert.hours,
    ),
    ClimateAlertType.drySpell => l10n.alertDrySpellBody(
      alert.metricValue.round(),
    ),
    ClimateAlertType.heatwave => l10n.alertHeatBody(alert.metricValue.round()),
    ClimateAlertType.waterlogging => l10n.alertWaterloggingBody,
  };
}

String alertWindow(BuildContext context, ClimateAlert alert) {
  return '${AppFormatters.shortDate(context, alert.start)} – '
      '${AppFormatters.shortDate(context, alert.end)}';
}

List<String> alertActions(BuildContext context, ClimateAlertType type) {
  final l10n = context.l10n;
  return switch (type) {
    ClimateAlertType.heavyRain => [
      l10n.alertRainAction1,
      l10n.alertRainAction2,
      l10n.alertRainAction3,
    ],
    ClimateAlertType.drySpell => [
      l10n.alertDryAction1,
      l10n.alertDryAction2,
      l10n.alertDryAction3,
    ],
    ClimateAlertType.heatwave => [
      l10n.alertHeatAction1,
      l10n.alertHeatAction2,
      l10n.alertHeatAction3,
    ],
    ClimateAlertType.waterlogging => [
      l10n.alertWaterlogAction1,
      l10n.alertWaterlogAction2,
      l10n.alertWaterlogAction3,
    ],
  };
}
