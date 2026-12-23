import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/core/l10n/app_error_l10n.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/controller/favorite_controller.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/controller/state/favorite_state.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/widget/favorite_collection_header.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/widget/favorite_empty_state.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/widget/favorite_error_view.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/widget/favorite_filter_bar.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/widget/favorite_gif_grid.dart';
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

  void _onSortSelected(bool showNewestFirst) {
    setState(() {
      _selectedFilter = 2;
      if (!showNewestFirst) {
        _selectedFilter = 0;
      }
    });
  }

  void _onFilterSelected(int filter) {
    setState(() => _selectedFilter = filter);
  }

  List<Gif> _getVisibleGifs(List<Gif> gifs) {
    if (_selectedFilter == 2) {
      return gifs.reversed.toList(growable: false);
    }

    return gifs;
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<FavoriteController>();
    final state = controller.state;

    if (state.stateEnum == FavoriteStateEnum.initial ||
        state.stateEnum == FavoriteStateEnum.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.stateEnum == FavoriteStateEnum.error) {
      return FavoriteErrorView(
        error: state.error,
        onRetry: controller.loadFavorites,
      );
    }

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: FavoriteCollectionHeader(
            onSortSelected: _onSortSelected,
          ),
        ),
        SliverToBoxAdapter(
          child: FavoriteFilterBar(
            selectedFilter: _selectedFilter,
            onFilterSelected: _onFilterSelected,
          ),
        ),
        if (state.stateEnum == FavoriteStateEnum.empty)
          const FavoriteEmptyState()
        else
          FavoriteGifGrid(
            gifs: _getVisibleGifs(state.gifs),
            onGifTap: (gif) {
              context.pushNamed('/viewer', arguments: gif);
            },
            onRemove: _removeFavorite,
          ),
      ],
    );
  }
}
