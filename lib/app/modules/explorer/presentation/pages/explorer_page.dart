import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/modules/explorer/presentation/controller/explorer_controller.dart';
import 'package:gif_explorer/app/modules/explorer/presentation/widget/explorer_categories_header.dart';
import 'package:gif_explorer/app/modules/explorer/presentation/widget/explorer_categories_list.dart';
import 'package:gif_explorer/app/modules/explorer/presentation/widget/explorer_feed_title.dart';
import 'package:gif_explorer/app/modules/explorer/presentation/widget/explorer_load_more_error.dart';
import 'package:gif_explorer/app/modules/explorer/presentation/widget/explorer_loading_more.dart';
import 'package:gif_explorer/app/modules/explorer/presentation/widget/explorer_powered_by.dart';
import 'package:gif_explorer/app/modules/explorer/presentation/widget/explorer_search_field.dart';
import 'package:gif_explorer/app/modules/explorer/presentation/widget/trending_content_widget.dart';

class ExplorerPage extends StatefulWidget {
  const ExplorerPage({super.key});

  @override
  State<ExplorerPage> createState() => _ExplorerPageState();
}

class _ExplorerPageState extends State<ExplorerPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      unawaited(
        context.read<ExplorerController>().loadTrendingGifs(
          limit: 4,
          offset: 0,
        ),
      );
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final position = _scrollController.position;

    // Começa a buscar antes de chegar exatamente ao fim.
    if (position.extentAfter > 400) return;

    final explorerController = context.read<ExplorerController>();
    final state = explorerController.state;

    // Evita chamadas duplicadas e requisições quando não há mais resultados.
    if (state.isLoadingMore ||
        !state.hasMore ||
        state.gifs.isEmpty ||
        state.loadMoreError != null) {
      return;
    }

    unawaited(explorerController.loadMoreTrendingGifs());
  }

  void _searchGifs(String query) {
    unawaited(
      context.read<ExplorerController>().searchGifs(
        limit: 4,
        offset: 0,
        query: query,
      ),
    );
  }

  void _showTrending() {
    unawaited(
      context.read<ExplorerController>().loadTrendingGifs(limit: 4, offset: 0),
    );
  }

  void _retryCurrentFeed() {
    final controller = context.read<ExplorerController>();
    final query = controller.state.searchQuery;

    if (query == null) {
      unawaited(controller.loadTrendingGifs(limit: 4, offset: 0));
      return;
    }

    unawaited(controller.searchGifs(limit: 4, offset: 0, query: query));
  }

  void _retryLoadMore() {
    unawaited(
      context.read<ExplorerController>().loadMoreTrendingGifs(),
    );
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final explorerController = context.watch<ExplorerController>();
    final explorerState = explorerController.state;
    final l10n = S.of(context);

    final feedTitle = explorerState.searchQuery == null
        ? l10n.feedTrending
        : l10n.feedCategory(explorerState.searchQuery!);

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(
            child: ExplorerSearchField(
              searchInputError: explorerState.searchInputError,
              onSubmitted: _searchGifs,
            ),
          ),
          const SliverToBoxAdapter(
            child: ExplorerCategoriesHeader(),
          ),
          SliverToBoxAdapter(
            child: ExplorerCategoriesList(
              onTrendingTap: _showTrending,
              onFunnyTap: () => _searchGifs('funny'),
              onLoveTap: () => _searchGifs('love'),
              onGamingTap: () => _searchGifs('gaming'),
            ),
          ),
          SliverToBoxAdapter(
            child: ExplorerFeedTitle(title: feedTitle),
          ),
          const SliverToBoxAdapter(
            child: ExplorerPoweredBy(),
          ),
          TrendingContentWidget(
            state: explorerState,
            onRetry: _retryCurrentFeed,
            onGifTap: (gif) {
              context.pushNamed('/viewer', arguments: gif);
            },
          ),
          if (explorerState.isLoadingMore)
            const ExplorerLoadingMore(),
          if (explorerState.loadMoreError != null)
            ExplorerLoadMoreError(
              error: explorerState.loadMoreError!,
              onRetry: _retryLoadMore,
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}
