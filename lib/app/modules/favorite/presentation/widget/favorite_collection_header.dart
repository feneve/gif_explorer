import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';

class FavoriteCollectionHeader extends StatelessWidget {
  const FavoriteCollectionHeader({
    required this.onSortSelected,
    super.key,
  });

  final ValueChanged<bool> onSortSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final l10n = S.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      child: Row(
        children: [
          Icon(
            Icons.favorite,
            color: colors.primary,
            size: 28,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              l10n.collectionTitle,
              style: TextStyle(
                color: colors.text,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          PopupMenuButton<bool>(
            tooltip: l10n.sortFavoritesTooltip,
            icon: Icon(Icons.tune, color: colors.text),
            onSelected: onSortSelected,
            itemBuilder: (context) => [
              PopupMenuItem<bool>(
                value: true,
                child: Text(l10n.sortNewestFirst),
              ),
              PopupMenuItem<bool>(
                value: false,
                child: Text(l10n.sortDefault),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
