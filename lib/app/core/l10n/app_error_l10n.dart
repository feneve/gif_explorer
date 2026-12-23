import 'package:gif_explorer/app/core/errors/app_error.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';

extension AppErrorL10n on AppError {
  String label(S l10n) {
    return switch (this) {
      AppError.searchEmptyQuery => l10n.searchEmptyQueryError,
      AppError.searchTooLong => l10n.searchTooLongError,
      AppError.network => l10n.networkError,
      AppError.invalidResponse => l10n.invalidResponseError,
      AppError.unexpected => l10n.unexpectedError,
      AppError.loadGifs => l10n.loadGifsError,
      AppError.loadFavorites => l10n.loadFavoritesError,
      AppError.removeFavorite => l10n.removeFavoriteError,
      AppError.favoriteNotFound => l10n.favoriteNotFoundError,
      AppError.checkFavorite => l10n.checkFavoriteError,
      AppError.addFavorite => l10n.addFavoriteActionError,
      AppError.removeFavoriteAction => l10n.removeFavoriteActionError,
    };
  }
}
