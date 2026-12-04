import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/l10n_extension.dart';
import '../l10n/locale_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

class LanguagePillButton extends ConsumerWidget {
  const LanguagePillButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBangla = Localizations.localeOf(context).languageCode == 'bn';
    return OutlinedButton.icon(
      onPressed: () => ref.read(localeProvider.notifier).toggle(),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 36),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        side: const BorderSide(color: AppColors.line),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.inkMuted,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        textStyle: const TextStyle(
          fontFamily: 'HindSiliguri',
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      icon: const Icon(Icons.translate_rounded, size: 15),
      label: Text(isBangla ? context.l10n.english : context.l10n.bangla),
    );
  }
}
