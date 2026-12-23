import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/core/l10n/app_error_l10n.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';
import 'package:gif_explorer/app/modules/viewer/presentation/controller/viewer_controller.dart';
import 'package:gif_explorer/app/modules/shared/domain/entities/gif.dart';
import 'package:share_plus/share_plus.dart';


class ViewerPage extends StatefulWidget {
  const ViewerPage({
    required this.gif,
    super.key,
  });

  final Gif gif;

  @override
  State<ViewerPage> createState() => _ViewerPageState();
}

class _ViewerPageState extends State<ViewerPage> {
  @override
  void initState() {
    super.initState();

    // Aguarda a primeira montagem da tela antes de carregar o estado.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      unawaited(
        context.read<ViewerController>().loadFavoriteStatus(
          gifId: widget.gif.id,
        ),
      );
    });
  }

  Future<void> _shareGif() async {
    final shareText = widget.gif.title.isEmpty
        ? widget.gif.originalUrl
        : '${widget.gif.title}\n${widget.gif.originalUrl}';

    await SharePlus.instance.share(
      ShareParams(text: shareText),
    );
  }

  Future<void> _copyLink() async {
    await Clipboard.setData(
      ClipboardData(text: widget.gif.originalUrl),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(S.of(context).linkCopied),
      ),
    );
  }

  Future<void> _toggleFavorite() async {
    final controller = context.read<ViewerController>();

    if (controller.state.isCheckingFavorite ||
        controller.state.isUpdatingFavorite) {
      return;
    }

    await controller.toggleFavorite(widget.gif);

    if (!mounted) return;

    final state = controller.state;
    final l10n = S.of(context);
    final message = state.error != null
        ? state.error!.label(l10n)
        : (state.isFavorite
            ? l10n.favoriteAdded
            : l10n.favoriteRemoved);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final l10n = S.of(context);
    final viewerController = context.watch<ViewerController>();
    final viewerState = viewerController.state;

    final favoriteActionEnabled =
        !viewerState.isCheckingFavorite && !viewerState.isUpdatingFavorite;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        leading: IconButton(
          tooltip: l10n.backTooltip,
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const SizedBox.shrink(),
        actions: [
          IconButton(
            tooltip: viewerState.isFavorite
                ? l10n.removeFavoriteTooltip
                : l10n.addFavoriteTooltip,
            onPressed: favoriteActionEnabled ? _toggleFavorite : null,
            icon: viewerState.isUpdatingFavorite
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(
                    viewerState.isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: colors.primary,
                  ),
          ),
          IconButton(
            tooltip: l10n.shareTooltip,
            onPressed: _shareGif,
            icon: const Icon(Icons.share_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Image.network(
                        widget.gif.originalUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return ColoredBox(
                            color: colors.surfaceVariant,
                            child: Icon(
                              Icons.broken_image_outlined,
                              color: colors.textMuted,
                              size: 48,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.gif.title.isEmpty
                        ? l10n.untitledGif
                        : widget.gif.title,
                    style: TextStyle(
                      color: colors.text,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: _shareGif,
                    icon: const Icon(Icons.share),
                    label: Text(l10n.shareGifButton),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _copyLink,
                    icon: const Icon(Icons.content_copy),
                    label: Text(l10n.copyLinkButton),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: favoriteActionEnabled ? _toggleFavorite : null,
                    icon: Icon(
                      viewerState.isFavorite
                          ? Icons.favorite
                          : Icons.bookmark_border,
                    ),
                    label: Text(
                      viewerState.isFavorite
                          ? l10n.removeFromFavoritesButton
                          : l10n.addToFavoritesButton,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}