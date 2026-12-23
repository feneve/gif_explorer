import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';

class ViewerAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ViewerAppBar({
    required this.isFavorite,
    required this.isUpdatingFavorite,
    required this.onBack,
    required this.onShare,
    required this.onToggleFavorite,
    super.key,
  });

  final bool isFavorite;
  final bool isUpdatingFavorite;
  final VoidCallback onBack;
  final VoidCallback onShare;
  final VoidCallback? onToggleFavorite;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final l10n = S.of(context);

    return AppBar(
      backgroundColor: colors.background,
      leading: IconButton(
        tooltip: l10n.backTooltip,
        onPressed: onBack,
        icon: const Icon(Icons.arrow_back),
      ),
      title: const SizedBox.shrink(),
      actions: [
        IconButton(
          tooltip: isFavorite
              ? l10n.removeFavoriteTooltip
              : l10n.addFavoriteTooltip,
          onPressed: onToggleFavorite,
          icon: isUpdatingFavorite
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: colors.primary,
                ),
        ),
        IconButton(
          tooltip: l10n.shareTooltip,
          onPressed: onShare,
          icon: const Icon(Icons.share_outlined),
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}
