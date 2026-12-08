import 'package:fpdart/fpdart.dart';
import 'package:gif_explorer/app/core/failures/failure.dart';
import 'package:gif_explorer/app/modules/favorite/domain/repository/favorites_repository.dart';
import 'package:gif_explorer/app/modules/shared/domain/entities/gif.dart';

class GetFavoriteGifs {
  final IFavoritesRepository _repository;

  const GetFavoriteGifs(this._repository);

  Future<Either<IFailure, List<Gif>>> call() {
    return _repository.getFavorites();
  }
}