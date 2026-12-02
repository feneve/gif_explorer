import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/modules/favorite/data/datasource/favorites_local_data_source.dart';
import 'package:gif_explorer/app/modules/favorite/data/repository/favorites_repository.dart';
import 'package:gif_explorer/app/modules/favorite/domain/repository/favorites_repository.dart';
import 'package:gif_explorer/app/modules/favorite/domain/usecase/add_favorite_gif.dart';
import 'package:gif_explorer/app/modules/favorite/domain/usecase/get_favorite_gifs.dart';
import 'package:gif_explorer/app/modules/favorite/domain/usecase/is_favorite_gif.dart';
import 'package:gif_explorer/app/modules/favorite/domain/usecase/remove_favorite_gif.dart';

void registerFavoriteBindings(ModularContext c) {
  c
    ..addSingleton<IFavoritesLocalDataSource>(
      FavoritesLocalDataSource.new,
    )
    ..addSingleton<IFavoritesRepository>(
      FavoritesRepository.new,
    )
    ..addSingleton<AddFavoriteGif>(
      AddFavoriteGif.new,
    )
    ..addSingleton<RemoveFavoriteGif>(
      RemoveFavoriteGif.new,
    )
    ..addSingleton<GetFavoriteGifs>(
      GetFavoriteGifs.new,
    )
    ..addSingleton<IsFavoriteGif>(
      IsFavoriteGif.new,
    );
}