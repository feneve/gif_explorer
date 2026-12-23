import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({
    required this.isDark,
    required this.onToggle,
    super.key,
  });

  final bool isDark;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final l10n = S.of(context);

    return IconButton(
      tooltip: isDark
          ? l10n.themeToggleToLight
          : l10n.themeToggleToDark,
      onPressed: onToggle,
      icon: Icon(
        isDark ? Icons.dark_mode : Icons.light_mode,
        color: colors.text,
      ),
    );
  }
}
