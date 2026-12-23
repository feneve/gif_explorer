import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/core/l10n/app_error_l10n.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';
import 'package:gif_explorer/app/modules/viewer/presentation/controller/viewer_controller.dart';
import 'package:gif_explorer/app/modules/viewer/presentation/widget/viewer_actions.dart';
import 'package:gif_explorer/app/modules/viewer/presentation/widget/viewer_app_bar.dart';
import 'package:gif_explorer/app/modules/viewer/presentation/widget/viewer_gif_image.dart';
import 'package:gif_explorer/app/modules/viewer/presentation/widget/viewer_gif_title.dart';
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
    final viewerController = context.watch<ViewerController>();
    final viewerState = viewerController.state;

    final favoriteActionEnabled =
        !viewerState.isCheckingFavorite && !viewerState.isUpdatingFavorite;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: ViewerAppBar(
        isFavorite: viewerState.isFavorite,
        isUpdatingFavorite: viewerState.isUpdatingFavorite,
        onBack: () => context.pop(),
        onShare: _shareGif,
        onToggleFavorite: favoriteActionEnabled ? _toggleFavorite : null,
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
                  ViewerGifImage(url: widget.gif.originalUrl),
                  const SizedBox(height: 16),
                  ViewerGifTitle(title: widget.gif.title),
                  const SizedBox(height: 24),
                  ViewerActions(
                    isFavorite: viewerState.isFavorite,
                    onShare: _shareGif,
                    onCopyLink: _copyLink,
                    onToggleFavorite:
                        favoriteActionEnabled ? _toggleFavorite : null,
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
