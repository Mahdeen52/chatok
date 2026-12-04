import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/field.dart';
import '../utils/field_labels.dart';

class WaterSourceSelector extends StatelessWidget {
  const WaterSourceSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final WaterSource selected;
  final ValueChanged<WaterSource> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final source in WaterSource.values)
          _WaterChip(
            label: waterSourceLabel(context, source),
            icon: waterSourceIcon(source),
            selected: selected == source,
            onTap: () => onChanged(source),
          ),
      ],
    );
  }
}

class _WaterChip extends StatelessWidget {
  const _WaterChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? AppColors.canopySoft : AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: selected ? AppColors.canopy : AppColors.line,
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 15,
              color: selected ? AppColors.canopy : AppColors.inkMuted,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: selected ? AppColors.canopyDeep : AppColors.inkMuted,
              ),
            ),
            if (selected) ...[
              const SizedBox(width: 5),
              const Icon(
                Icons.check_rounded,
                size: 13,
                color: AppColors.canopy,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
