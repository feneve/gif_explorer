import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/services/localization/language_state.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';
import 'package:gif_explorer/app/modules/bottom_menu/presentation/widget/language_selector_button.dart';
import 'package:gif_explorer/app/modules/bottom_menu/presentation/widget/theme_toggle_button.dart';

class AppShellAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AppShellAppBar({
    required this.isDark,
    required this.language,
    required this.onLanguageChanged,
    required this.onToggleTheme,
    super.key,
  });

  final bool isDark;
  final AppLanguage language;
  final ValueChanged<AppLanguage> onLanguageChanged;
  final VoidCallback onToggleTheme;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final l10n = S.of(context);

    return AppBar(
      backgroundColor: colors.surface,
      foregroundColor: colors.text,
      title: Text(l10n.appTitle),
      actions: [
        LanguageSelectorButton(
          language: language,
          onLanguageChanged: onLanguageChanged,
        ),
        ThemeToggleButton(
          isDark: isDark,
          onToggle: onToggleTheme,
        ),
      ],
    );
  }
}
