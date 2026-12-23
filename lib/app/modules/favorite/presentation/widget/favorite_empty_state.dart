import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';

class FavoriteEmptyState extends StatelessWidget {
  const FavoriteEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final l10n = S.of(context);

    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Text(
          l10n.emptyFavorites,
          style: TextStyle(color: colors.textMuted),
        ),
      ),
    );
  }
}
