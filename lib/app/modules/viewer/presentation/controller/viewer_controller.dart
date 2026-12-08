import 'package:gif_explorer/app/core/services/reactive/reactive_controller.dart';
import 'package:gif_explorer/app/modules/favorite/domain/usecase/add_favorite_gif.dart';
import 'package:gif_explorer/app/modules/favorite/domain/usecase/is_favorite_gif.dart';
import 'package:gif_explorer/app/modules/favorite/domain/usecase/remove_favorite_gif.dart';
import 'package:gif_explorer/app/modules/viewer/presentation/controller/state/viewer_state.dart';
import 'package:gif_explorer/app/modules/shared/domain/entities/gif.dart';

class ViewerController extends ReactiveController<ViewerState> {
  ViewerController(
    this._isFavoriteGif,
    this._addFavoriteGif,
    this._removeFavoriteGif,
  ) : super(const ViewerState());

  final IsFavoriteGif _isFavoriteGif;
  final AddFavoriteGif _addFavoriteGif;
  final RemoveFavoriteGif _removeFavoriteGif;

  Future<void> loadFavoriteStatus({required String gifId}) async {
    emit(
      state.copyWith(
        isCheckingFavorite: true,
        clearErrorMessage: true,
      ),
    );

    final result = await _isFavoriteGif(gifId: gifId);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            isCheckingFavorite: false,
            errorMessage: 'Não foi possível verificar o favorito.',
          ),
        );
      },
      (isFavorite) {
        emit(
          state.copyWith(
            isCheckingFavorite: false,
            isFavorite: isFavorite,
          ),
        );
      },
    );
  }

  Future<void> toggleFavorite(Gif gif) async {
    if (state.isCheckingFavorite || state.isUpdatingFavorite) return;

    emit(
      state.copyWith(
        isUpdatingFavorite: true,
        clearErrorMessage: true,
      ),
    );

    if (state.isFavorite) {
      final result = await _removeFavoriteGif(gifId: gif.id);

      result.fold(
        (failure) {
          emit(
            state.copyWith(
              isUpdatingFavorite: false,
              errorMessage: 'Não foi possível remover dos favoritos.',
            ),
          );
        },
        (_) {
          emit(
            state.copyWith(
              isFavorite: false,
              isUpdatingFavorite: false,
            ),
          );
        },
      );

      return;
    }

    final result = await _addFavoriteGif(gif: gif);

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            isUpdatingFavorite: false,
            errorMessage: 'Não foi possível adicionar aos favoritos.',
          ),
        );
      },
      (_) {
        emit(
          state.copyWith(
            isFavorite: true,
            isUpdatingFavorite: false,
          ),
        );
      },
    );
  }
}