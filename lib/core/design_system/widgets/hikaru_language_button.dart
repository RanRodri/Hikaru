import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../../localization/locale_controller.dart';
import '../../localization/locale_names.dart';
import '../../localization/supported_locales.dart';
import '../tokens/app_colors.dart';
import '../tokens/app_font_sizes.dart';
import '../tokens/app_typography.dart';

/// A globe icon that opens a menu with every supported language.
///
/// The choice is saved by [LocaleController], so it applies to the whole app
/// and survives restarts. It is the same preference as the language card in
/// Profile. Use it on screens that appear before the user can reach Profile.
class HikaruLanguageButton extends ConsumerWidget {
  const HikaruLanguageButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = Localizations.localeOf(context).languageCode;

    return PopupMenuButton<Locale>(
      tooltip: AppLocalizations.of(context).languageMenuTooltip,
      icon: const Icon(Icons.language_rounded, color: AppColors.champagneGold),
      color: AppColors.indigoBlue,
      surfaceTintColor: AppColors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.champagneGold.withValues(alpha: 0.4)),
      ),
      onSelected: (locale) =>
          ref.read(localeControllerProvider.notifier).setLocale(locale),
      itemBuilder: (context) => [
        for (final locale in supportedLocales)
          CheckedPopupMenuItem<Locale>(
            value: locale,
            checked: locale.languageCode == current,
            child: Text(
              localeNativeName(locale),
              style: AppTypography.body.copyWith(
                color: AppColors.white,
                fontSize: AppFontSizes.s14,
              ),
            ),
          ),
      ],
    );
  }
}
