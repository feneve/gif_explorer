import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/widget/favorite_filter_chip.dart';

class FavoriteFilterBar extends StatelessWidget {
  const FavoriteFilterBar({
    required this.selectedFilter,
    required this.onFilterSelected,
    super.key,
  });

  final int selectedFilter;
  final ValueChanged<int> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return SizedBox(
      height: 42,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          FavoriteFilterChip(
            label: l10n.filterAll,
            selected: selectedFilter == 0,
            onSelected: () => onFilterSelected(0),
          ),
          const SizedBox(width: 8),
          FavoriteFilterChip(
            label: l10n.filterRecentlyAdded,
            selected: selectedFilter == 2,
            onSelected: () => onFilterSelected(2),
          ),
        ],
      ),
    );
  }
}
