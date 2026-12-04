import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n_extension.dart';
import '../../domain/entities/field.dart';

String waterSourceLabel(BuildContext context, WaterSource source) {
  final l10n = context.l10n;
  return switch (source) {
    WaterSource.rain => l10n.waterRain,
    WaterSource.irrigation => l10n.waterIrrigation,
    WaterSource.both => l10n.waterBoth,
    WaterSource.none => l10n.waterNone,
  };
}

IconData waterSourceIcon(WaterSource source) {
  return switch (source) {
    WaterSource.rain => Icons.water_drop_outlined,
    WaterSource.irrigation => Icons.water_rounded,
    WaterSource.both => Icons.grass_rounded,
    WaterSource.none => Icons.block_rounded,
  };
}
