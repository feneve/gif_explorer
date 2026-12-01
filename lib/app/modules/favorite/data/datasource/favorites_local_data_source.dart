import 'package:shared_preferences/shared_preferences.dart';

abstract class IFavoritesLocalDataSource {
  Future<List<String>> getSavedGifs();

  Future<void> saveGifs(List<String> gifs);
}

class FavoritesLocalDataSource implements IFavoritesLocalDataSource {
  FavoritesLocalDataSource(
   this._preferences,
  );

  final SharedPreferences _preferences;

  static const String _favoritesKey = 'favorite_gifs';

  @override
  Future<List<String>> getSavedGifs() async {
    return _preferences.getStringList(_favoritesKey) ?? const [];
  }

  @override
  Future<void> saveGifs(List<String> gifs) async {
    final wasSaved = await _preferences.setStringList(_favoritesKey, gifs);

    if (!wasSaved) {
      throw StateError('Não foi possível salvar os favoritos.');
    }
  }
}