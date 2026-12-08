import 'package:fpdart/fpdart.dart';
import 'package:gif_explorer/app/core/failures/failure.dart';
import 'package:gif_explorer/app/modules/favorite/data/datasource/favorites_local_data_source.dart';
import 'package:gif_explorer/app/modules/favorite/data/mapper/favorite_gif_mapper.dart';
import 'package:gif_explorer/app/modules/favorite/domain/repository/favorites_repository.dart';
import 'package:gif_explorer/app/modules/shared/domain/entities/gif.dart';

class FavoritesRepository implements IFavoritesRepository {
  FavoritesRepository(this._localDataSource);

  final IFavoritesLocalDataSource _localDataSource;

  @override
  Future<Either<IFailure, List<Gif>>> getFavorites() async {
    try {
      final savedGifs = await _localDataSource.getSavedGifs();
      final gifs = savedGifs
          .map(FavoriteGifMapper.fromJson)
          .toList(growable: false);

      return Right<IFailure, List<Gif>>(gifs);
    } on FormatException {
      return Left<IFailure, List<Gif>>(InvalidResponseFailure());
    } catch (_) {
      return Left<IFailure, List<Gif>>(UnexpectedFailure());
    }
  }

  @override
  Future<Either<IFailure, bool>> isFavorite({
    required String gifId,
  }) async {
    final result = await getFavorites();

    return result.fold(
      (failure) => Left<IFailure, bool>(failure),
      (gifs) => Right<IFailure, bool>(
        gifs.any((gif) => gif.id == gifId),
      ),
    );
  }

  @override
  Future<Either<IFailure, Gif>> addFavorite({
    required Gif gif,
  }) async {
    try {
      final savedGifs = await _localDataSource.getSavedGifs();
      final gifs = savedGifs
          .map(FavoriteGifMapper.fromJson)
          .toList();

      final alreadySaved = gifs.any((savedGif) => savedGif.id == gif.id);

      if (!alreadySaved) {
        gifs.add(gif);
        final jsonGifs = gifs.map(FavoriteGifMapper.toJson).toList();
        await _localDataSource.saveGifs(jsonGifs);
      }

      return Right<IFailure, Gif>(gif);
    } on FormatException {
      return Left<IFailure, Gif>(InvalidResponseFailure());
    } catch (_) {
      return Left<IFailure, Gif>(UnexpectedFailure());
    }
  }

  @override
  Future<Either<IFailure, bool>> removeFavorite({
    required String gifId,
  }) async {
    try {
      final savedGifs = await _localDataSource.getSavedGifs();
      final gifs = savedGifs
          .map(FavoriteGifMapper.fromJson)
          .toList();

      final originalLength = gifs.length;
      gifs.removeWhere((gif) => gif.id == gifId);

      if (gifs.length == originalLength) {
        return Right<IFailure, bool>(false);
      }

      final jsonGifs = gifs.map(FavoriteGifMapper.toJson).toList();
      await _localDataSource.saveGifs(jsonGifs);

      return Right<IFailure, bool>(true);
    } on FormatException {
      return Left<IFailure, bool>(InvalidResponseFailure());
    } catch (_) {
      return Left<IFailure, bool>(UnexpectedFailure());
    }
  }
}