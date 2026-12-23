import 'package:gif_explorer/app/core/errors/app_error.dart';
import 'package:gif_explorer/app/core/services/reactive/reactive_state.dart';
import 'package:gif_explorer/app/modules/shared/domain/entities/gif.dart';

enum FavoriteStateEnum {
  initial,
  loading,
  success,
  empty,
  error,
}

class FavoriteState extends ReactiveState {
  final FavoriteStateEnum stateEnum;
  final List<Gif> gifs;
  final AppError? error;

  const FavoriteState({
    this.stateEnum = FavoriteStateEnum.initial,
    this.gifs = const [],
    this.error,
  });

  FavoriteState copyWith({
    FavoriteStateEnum? stateEnum,
    List<Gif>? gifs,
    AppError? error,
    bool clearError = false,
  }) {
    return FavoriteState(
      stateEnum: stateEnum ?? this.stateEnum,
      gifs: gifs ?? this.gifs,
      error: clearError ? null : error ?? this.error,
    );
  }
}
