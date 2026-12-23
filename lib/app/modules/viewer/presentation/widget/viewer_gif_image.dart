import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';

class ViewerGifImage extends StatelessWidget {
  const ViewerGifImage({
    required this.url,
    super.key,
  });

  final String url;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 1,
        child: Image.network(
          url,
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
    );
  }
}
