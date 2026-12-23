import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/services/localization/language_state.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';

class LanguageSelectorButton extends StatelessWidget {
  const LanguageSelectorButton({
    required this.language,
    required this.onLanguageChanged,
    super.key,
  });

  final AppLanguage language;
  final ValueChanged<AppLanguage> onLanguageChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final l10n = S.of(context);

    return PopupMenuButton<AppLanguage>(
      tooltip: l10n.languageTooltip,
      icon: Icon(Icons.translate, color: colors.text),
      initialValue: language,
      onSelected: onLanguageChanged,
      itemBuilder: (context) => [
        PopupMenuItem(
          value: AppLanguage.pt,
          child: Text(l10n.languagePortuguese),
        ),
        PopupMenuItem(
          value: AppLanguage.en,
          child: Text(l10n.languageEnglish),
        ),
      ],
    );
  }
}
