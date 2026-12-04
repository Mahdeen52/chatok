import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/l10n_extension.dart';
import '../l10n/locale_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

class LanguageToggle extends ConsumerWidget {
  const LanguageToggle({super.key, this.fullWidth = true});

  final bool fullWidth;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final options = [
      (code: 'en', label: context.l10n.english),
      (code: 'bn', label: context.l10n.bangla),
    ];

    final toggle = Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceAlt,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
        children: [
          for (final option in options)
            Flexible(
              fit: fullWidth ? FlexFit.tight : FlexFit.loose,
              child: GestureDetector(
                onTap: () => ref
                    .read(localeProvider.notifier)
                    .setLanguageCode(option.code),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: locale.languageCode == option.code
                        ? AppColors.surface
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    boxShadow: locale.languageCode == option.code
                        ? [
                            BoxShadow(
                              color: AppColors.ink.withValues(alpha: 0.07),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (locale.languageCode == option.code) ...[
                        const Icon(
                          Icons.check_rounded,
                          size: 14,
                          color: AppColors.canopy,
                        ),
                        const SizedBox(width: 4),
                      ],
                      Text(
                        option.label,
                        style: TextStyle(
                          fontFamily: 'HindSiliguri',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: locale.languageCode == option.code
                              ? AppColors.canopyDeep
                              : AppColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );

    return toggle;
  }
}
