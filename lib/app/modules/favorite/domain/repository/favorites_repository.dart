import 'package:fpdart/fpdart.dart';
import 'package:gif_explorer/app/core/failures/failure.dart';
import 'package:gif_explorer/app/modules/shared/domain/entities/gif.dart';

abstract class IFavoritesRepository {
  Future<Either<IFailure, List<Gif>>> getFavorites();

  Future<Either<IFailure, bool>> isFavorite({
    required String gifId,
  });

  Future<Either<IFailure, Gif>> addFavorite({
    required Gif gif,
  });

  Future<Either<IFailure, bool>> removeFavorite({
    required String gifId,
  });
}