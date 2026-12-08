import 'package:fpdart/fpdart.dart';
import 'package:gif_explorer/app/core/failures/failure.dart';
import 'package:gif_explorer/app/modules/favorite/domain/repository/favorites_repository.dart';
import 'package:gif_explorer/app/modules/shared/domain/entities/gif.dart';

class AddFavoriteGif {
  final IFavoritesRepository _repository;

  const AddFavoriteGif(this._repository);

  Future<Either<IFailure, Gif>> call({
    required Gif gif,
  }) {
    return _repository.addFavorite(gif: gif);
  }
}