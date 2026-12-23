import 'package:flutter/material.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/widget/favorite_gif_card.dart';
import 'package:gif_explorer/app/modules/shared/domain/entities/gif.dart';

class FavoriteGifGrid extends StatelessWidget {
  const FavoriteGifGrid({
    required this.gifs,
    required this.onGifTap,
    required this.onRemove,
    super.key,
  });

  final List<Gif> gifs;
  final ValueChanged<Gif> onGifTap;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.all(20),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final gif = gifs[index];

            return FavoriteGifCard(
              gif: gif,
              onTap: () => onGifTap(gif),
              onRemove: () => onRemove(gif.id),
            );
          },
          childCount: gifs.length,
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.9,
        ),
      ),
    );
  }
}
