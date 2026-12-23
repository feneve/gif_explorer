import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/modules/explorer/presentation/widget/category_pill.dart';

class ExplorerCategoriesList extends StatelessWidget {
  const ExplorerCategoriesList({
    required this.onTrendingTap,
    required this.onFunnyTap,
    required this.onLoveTap,
    required this.onGamingTap,
    super.key,
  });

  final VoidCallback onTrendingTap;
  final VoidCallback onFunnyTap;
  final VoidCallback onLoveTap;
  final VoidCallback onGamingTap;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return SizedBox(
      height: 48,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        children: [
          CategoryPill(
            label: l10n.categoryTrending,
            onTap: onTrendingTap,
          ),
          CategoryPill(
            label: l10n.categoryFunny,
            onTap: onFunnyTap,
          ),
          CategoryPill(
            label: l10n.categoryLove,
            onTap: onLoveTap,
          ),
          CategoryPill(
            label: l10n.categoryGaming,
            onTap: onGamingTap,
          ),
        ],
      ),
    );
  }
}
