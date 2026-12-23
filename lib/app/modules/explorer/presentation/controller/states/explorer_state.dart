import 'package:gif_explorer/app/core/errors/app_error.dart';
import 'package:gif_explorer/app/core/services/reactive/reactive_state.dart';
import 'package:gif_explorer/app/modules/shared/domain/entities/gif.dart';

enum ExplorerStateEnum { loading, success, error, initial, empty }

class ExplorerState extends ReactiveState {
  final ExplorerStateEnum stateEnum;
  final List<Gif> gifs;
  final AppError? error;
  final bool isLoadingMore;
  final bool hasMore;
  final AppError? loadMoreError;
  final String? searchQuery;
  final AppError? searchInputError;

  const ExplorerState({
    this.gifs = const [],
    this.error,
    this.stateEnum = ExplorerStateEnum.initial,
    this.isLoadingMore = false,
    this.hasMore = false,
    this.loadMoreError,
    this.searchQuery,
    this.searchInputError,
  });

  ExplorerState copyWith({
    ExplorerStateEnum? stateEnum,
    List<Gif>? gifs,
    AppError? error,
    bool? isLoadingMore,
    bool? hasMore,
    AppError? loadMoreError,
    bool clearError = false,
    bool clearLoadMoreError = false,
    String? searchQuery,
    AppError? searchInputError,
    bool clearSearchQuery = false,
    bool clearSearchInputError = false,
  }) {
    return ExplorerState(
      stateEnum: stateEnum ?? this.stateEnum,
      gifs: gifs ?? this.gifs,
      error: clearError ? null : error ?? this.error,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      loadMoreError: clearLoadMoreError
          ? null
          : loadMoreError ?? this.loadMoreError,
      searchQuery:
          clearSearchQuery ? null : searchQuery ?? this.searchQuery,
      searchInputError: clearSearchInputError
          ? null
          : searchInputError ?? this.searchInputError,
    );
  }
}
