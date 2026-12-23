import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/core/l10n/app_error_l10n.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/controller/favorite_controller.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/controller/state/favorite_state.dart';
import 'package:gif_explorer/app/modules/shared/domain/entities/gif.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  int _selectedFilter = 0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      unawaited(
        context.read<FavoriteController>().loadFavorites(),
      );
    });
  }

  Future<void> _removeFavorite(String gifId) async {
    final controller = context.read<FavoriteController>();
    await controller.removeFavorite(gifId);

    if (!mounted) return;

    final error = controller.state.error;
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.label(S.of(context)))),
      );
    }
  }

  List<Gif> _getVisibleGifs(List<Gif> gifs) {
    if (_selectedFilter == 2) {
      return gifs.reversed.toList(growable: false);
    }

    return gifs;
  }

  // Mantenha aqui o seu método build atual.

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final l10n = S.of(context);
    final controller = context.watch<FavoriteController>();
    final state = controller.state;

    if (state.stateEnum == FavoriteStateEnum.initial ||
        state.stateEnum == FavoriteStateEnum.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.stateEnum == FavoriteStateEnum.error) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              state.error?.label(l10n) ?? l10n.loadFavoritesError,
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.textMuted),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => controller.loadFavorites(),
              child: Text(l10n.retry),
            ),
          ],
        ),
      );
    }

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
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
                  onSelected: (showNewestFirst) {
                    setState(() {
                      _selectedFilter = 2;
                      if (!showNewestFirst) {
                        _selectedFilter = 0;
                      }
                    });
                  },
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
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _CollectionFilterChip(
                  label: l10n.filterAll,
                  selected: _selectedFilter == 0,
                  onSelected: () => setState(() => _selectedFilter = 0),
                ),
                
                const SizedBox(width: 8),
                _CollectionFilterChip(
                  label: l10n.filterRecentlyAdded,
                  selected: _selectedFilter == 2,
                  onSelected: () => setState(() => _selectedFilter = 2),
                ),
              ],
            ),
          ),
        ),
        if (state.stateEnum == FavoriteStateEnum.empty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                l10n.emptyFavorites,
                style: TextStyle(color: colors.textMuted),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final gifs = _getVisibleGifs(state.gifs);
                  final gif = gifs[index];

                  return _FavoriteGifCard(
                    gif: gif,
                    onTap: () {
                      context.pushNamed('/viewer', arguments: gif);
                    },
                    onRemove: () => _removeFavorite(gif.id),
                  );
                },
                childCount: state.gifs.length,
              ),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.9,
              ),
            ),
          ),
      ],
    );
  }
}

class _CollectionFilterChip extends StatelessWidget {
  const _CollectionFilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;

    return ChoiceChip(
      label: Text(label),
      selected: selected,
      showCheckmark: false,
      onSelected: (_) => onSelected(),
      selectedColor: colors.primary,
      backgroundColor: colors.surfaceVariant,
      labelStyle: TextStyle(
        color: selected ? Colors.white : colors.textMuted,
      ),
      shape: const StadiumBorder(),
      side: BorderSide.none,
    );
  }
}

class _FavoriteGifCard extends StatelessWidget {
  const _FavoriteGifCard({
    required this.gif,
    required this.onTap,
    required this.onRemove,
  });

  final Gif gif;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;

    return Material(
      color: colors.surfaceVariant,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              gif.previewUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return ColoredBox(
                  color: colors.surfaceVariant,
                  child: Icon(
                    Icons.broken_image_outlined,
                    color: colors.textMuted,
                  ),
                );
              },
            ),
            Positioned(
              top: 8,
              right: 8,
              child: Material(
                color: colors.primary,
                shape: const CircleBorder(),
                child: IconButton(
                  tooltip: S.of(context).removeFavoriteTooltip,
                  onPressed: onRemove,
                  icon: const Icon(
                    Icons.favorite,
                    color: Colors.white,
                    size: 18,
                  ),
                  constraints: const BoxConstraints.tightFor(
                    width: 36,
                    height: 36,
                  ),
                  padding: EdgeInsets.zero,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}