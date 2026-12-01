import 'package:fpdart/fpdart.dart';
import 'package:gif_explorer/app/core/failures/failure.dart';
import 'package:gif_explorer/app/modules/favorite/domain/repository/favorites_repository.dart';

class IsFavoriteGif {
  final IFavoritesRepository _repository;

  const IsFavoriteGif(this._repository);

  Future<Either<IFailure, bool>> call({
    required String gifId,
  }) {
    return _repository.isFavorite(gifId: gifId);
  }
}