import 'package:gif_explorer/app/core/services/reactive/reactive_controller.dart';
import 'package:gif_explorer/app/modules/favorite/domain/usecase/get_favorite_gifs.dart';
import 'package:gif_explorer/app/modules/favorite/domain/usecase/remove_favorite_gif.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/controller/state/favorite_state.dart';

class FavoriteController extends ReactiveController<FavoriteState> {
  FavoriteController(
    this._getFavoriteGifs,
    this._removeFavoriteGif,
  ) : super(const FavoriteState());

  final GetFavoriteGifs _getFavoriteGifs;
  final RemoveFavoriteGif _removeFavoriteGif;

  Future<void> loadFavorites() async {
    emit(
      state.copyWith(
        stateEnum: FavoriteStateEnum.loading,
        clearErrorMessage: true,
      ),
    );

    final result = await _getFavoriteGifs();

    result.fold(
      (_) {
        emit(
          state.copyWith(
            stateEnum: FavoriteStateEnum.error,
            errorMessage: 'Não foi possível carregar os favoritos.',
          ),
        );
      },
      (gifs) {
        emit(
          FavoriteState(
            stateEnum: gifs.isEmpty
                ? FavoriteStateEnum.empty
                : FavoriteStateEnum.success,
            gifs: gifs,
          ),
        );
      },
    );
  }

  Future<void> removeFavorite(String gifId) async {
    final result = await _removeFavoriteGif(gifId: gifId);

    result.fold(
      (_) {
        emit(
          state.copyWith(
            errorMessage: 'Não foi possível remover este GIF.',
          ),
        );
      },
      (removed) {
        if (!removed) {
          emit(
            state.copyWith(
              errorMessage: 'Este GIF não está nos favoritos.',
            ),
          );
          return;
        }

        final updatedGifs = state.gifs
            .where((gif) => gif.id != gifId)
            .toList(growable: false);

        emit(
          FavoriteState(
            stateEnum: updatedGifs.isEmpty
                ? FavoriteStateEnum.empty
                : FavoriteStateEnum.success,
            gifs: updatedGifs,
          ),
        );
      },
    );
  }
}