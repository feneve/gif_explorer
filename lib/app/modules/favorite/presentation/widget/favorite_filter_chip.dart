import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';

class FavoriteFilterChip extends StatelessWidget {
  const FavoriteFilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;

    return ChoiceChip(
      label: Text(label),
      selected: selected,
      showCheckmark: false,
      onSelected: (_) => onSelected(),
      selectedColor: colors.primary,
      backgroundColor: colors.surfaceVariant,
      labelStyle: TextStyle(
        color: selected ? Colors.white : colors.textMuted,
      ),
      shape: const StadiumBorder(),
      side: BorderSide.none,
    );
  }
}
