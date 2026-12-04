import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

enum StatusTone { good, caution, danger, info, brand, water, neutral }

extension StatusToneStyle on StatusTone {
  Color get foreground => switch (this) {
    StatusTone.good => AppColors.success,
    StatusTone.caution => AppColors.warning,
    StatusTone.danger => AppColors.danger,
    StatusTone.info => AppColors.info,
    StatusTone.brand => AppColors.canopy,
    StatusTone.water => AppColors.water,
    StatusTone.neutral => AppColors.inkMuted,
  };

  Color get background => switch (this) {
    StatusTone.good => AppColors.successSoft,
    StatusTone.caution => AppColors.warningSoft,
    StatusTone.danger => AppColors.dangerSoft,
    StatusTone.info => AppColors.infoSoft,
    StatusTone.brand => AppColors.canopySoft,
    StatusTone.water => AppColors.waterSoft,
    StatusTone.neutral => AppColors.surfaceAlt,
  };

  IconData get icon => switch (this) {
    StatusTone.good => Icons.check_circle_outline_rounded,
    StatusTone.caution => Icons.error_outline_rounded,
    StatusTone.danger => Icons.warning_amber_rounded,
    StatusTone.info => Icons.info_outline_rounded,
    StatusTone.brand => Icons.eco_outlined,
    StatusTone.water => Icons.water_drop_outlined,
    StatusTone.neutral => Icons.circle_outlined,
  };
}

class StatusChip extends StatelessWidget {
  const StatusChip({
    super.key,
    required this.label,
    this.tone = StatusTone.neutral,
    this.icon,
    this.dense = false,
  });

  final String label;
  final StatusTone tone;
  final IconData? icon;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final foreground = tone.foreground;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 8 : 10,
        vertical: dense ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: tone.background,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: foreground.withValues(alpha: 0.14)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon ?? tone.icon, size: dense ? 12 : 14, color: foreground),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'HindSiliguri',
                fontSize: dense ? 10.5 : 11.5,
                fontWeight: FontWeight.w600,
                color: foreground,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
