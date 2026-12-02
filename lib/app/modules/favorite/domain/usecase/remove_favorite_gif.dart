import 'package:fpdart/fpdart.dart';
import 'package:gif_explorer/app/core/failures/failure.dart';
import 'package:gif_explorer/app/modules/favorite/domain/repository/favorites_repository.dart';

class RemoveFavoriteGif {
  final IFavoritesRepository _repository;

  const RemoveFavoriteGif(this._repository);

  Future<Either<IFailure, bool>> call({
    required String gifId,
  }) {
    return _repository.removeFavorite(gifId: gifId);
  }
}