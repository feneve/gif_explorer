import 'package:gif_explorer/app/core/errors/app_error.dart';
import 'package:gif_explorer/app/core/services/reactive/reactive_state.dart';

class ViewerState extends ReactiveState {
  final bool isFavorite;
  final bool isCheckingFavorite;
  final bool isUpdatingFavorite;
  final AppError? error;

  const ViewerState({
    this.isFavorite = false,
    this.isCheckingFavorite = true,
    this.isUpdatingFavorite = false,
    this.error,
  });

  ViewerState copyWith({
    bool? isFavorite,
    bool? isCheckingFavorite,
    bool? isUpdatingFavorite,
    AppError? error,
    bool clearError = false,
  }) {
    return ViewerState(
      isFavorite: isFavorite ?? this.isFavorite,
      isCheckingFavorite: isCheckingFavorite ?? this.isCheckingFavorite,
      isUpdatingFavorite: isUpdatingFavorite ?? this.isUpdatingFavorite,
      error: clearError ? null : error ?? this.error,
    );
  }
}
