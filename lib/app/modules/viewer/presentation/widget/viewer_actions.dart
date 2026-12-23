import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';

class ViewerActions extends StatelessWidget {
  const ViewerActions({
    required this.isFavorite,
    required this.onShare,
    required this.onCopyLink,
    required this.onToggleFavorite,
    super.key,
  });

  final bool isFavorite;
  final VoidCallback onShare;
  final VoidCallback onCopyLink;
  final VoidCallback? onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          onPressed: onShare,
          icon: const Icon(Icons.share),
          label: Text(l10n.shareGifButton),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: onCopyLink,
          icon: const Icon(Icons.content_copy),
          label: Text(l10n.copyLinkButton),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: onToggleFavorite,
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.bookmark_border,
          ),
          label: Text(
            isFavorite
                ? l10n.removeFromFavoritesButton
                : l10n.addToFavoritesButton,
          ),
        ),
      ],
    );
  }
}
