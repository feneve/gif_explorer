import 'package:gif_explorer/app/core/services/reactive/reactive_state.dart';

class ViewerState extends ReactiveState {
  final bool isFavorite;
  final bool isCheckingFavorite;
  final bool isUpdatingFavorite;
  final String? errorMessage;

  const ViewerState({
    this.isFavorite = false,
    this.isCheckingFavorite = true,
    this.isUpdatingFavorite = false,
    this.errorMessage,
  });

  ViewerState copyWith({
    bool? isFavorite,
    bool? isCheckingFavorite,
    bool? isUpdatingFavorite,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return ViewerState(
      isFavorite: isFavorite ?? this.isFavorite,
      isCheckingFavorite: isCheckingFavorite ?? this.isCheckingFavorite,
      isUpdatingFavorite: isUpdatingFavorite ?? this.isUpdatingFavorite,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
    );
  }
}