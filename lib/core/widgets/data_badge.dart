import 'package:flutter/material.dart';

import '../l10n/l10n_extension.dart';
import 'status_chip.dart';

class DataBadge extends StatelessWidget {
  const DataBadge({
    super.key,
    required this.simulated,
    this.label,
    this.dense = true,
  });

  final bool simulated;
  final String? label;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final chip = StatusChip(
      label: label ??
          (simulated
              ? context.l10n.simulatedReadingLabel
              : context.l10n.manualReadingLabel),
      tone: simulated ? StatusTone.caution : StatusTone.water,
      icon: simulated ? Icons.science_outlined : Icons.edit_note_rounded,
      dense: dense,
    );

    if (!simulated) return chip;
    return Tooltip(message: context.l10n.simulatedNotice, child: chip);
  }
}
