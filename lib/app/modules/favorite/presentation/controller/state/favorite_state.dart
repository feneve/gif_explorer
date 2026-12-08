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
  final String? errorMessage;

  const FavoriteState({
    this.stateEnum = FavoriteStateEnum.initial,
    this.gifs = const [],
    this.errorMessage,
  });

  FavoriteState copyWith({
    FavoriteStateEnum? stateEnum,
    List<Gif>? gifs,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return FavoriteState(
      stateEnum: stateEnum ?? this.stateEnum,
      gifs: gifs ?? this.gifs,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
    );
  }
}