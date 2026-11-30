import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:share_plus/share_plus.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';
import 'package:gif_explorer/app/shared/domain/entities/gif.dart';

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
  // Estado temporário para demonstrar a aparência do botão.
  bool _isFavorite = false;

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
      const SnackBar(
        content: Text('Link do GIF copiado.'),
      ),
    );
  }

  void _toggleFavoritePreview() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        leading: IconButton(
          tooltip: 'Voltar',
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const SizedBox.shrink(),
        actions: [
          IconButton(
            tooltip: _isFavorite ? 'Remover dos favoritos' : 'Favoritar',
            onPressed: _toggleFavoritePreview,
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: colors.primary,
            ),
          ),
          IconButton(
            tooltip: 'Compartilhar',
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
                        ? 'GIF sem título'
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
                    label: const Text('Share GIF'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _copyLink,
                    icon: const Icon(Icons.content_copy),
                    label: const Text('Copy Link'),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: _toggleFavoritePreview,
                    icon: Icon(
                      _isFavorite
                          ? Icons.favorite
                          : Icons.bookmark_border,
                    ),
                    label: Text(
                      _isFavorite
                          ? 'Added to Favorites'
                          : 'Add to Favorites',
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