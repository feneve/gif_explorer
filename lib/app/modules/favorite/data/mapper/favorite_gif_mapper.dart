import 'dart:convert';

import 'package:gif_explorer/app/modules/shared/domain/entities/gif.dart';

class FavoriteGifMapper {
  FavoriteGifMapper._();

  static String toJson(Gif gif) {
    return jsonEncode({
      'id': gif.id,
      'title': gif.title,
      'previewUrl': gif.previewUrl,
      'originalUrl': gif.originalUrl,
    });
  }

  static Gif fromJson(String value) {
    final decoded = jsonDecode(value);

    if (decoded is! Map<String, dynamic>) {
      throw const FormatException(
        'Os dados salvos do GIF não têm o formato esperado.',
      );
    }

    final id = decoded['id'];
    final title = decoded['title'];
    final previewUrl = decoded['previewUrl'];
    final originalUrl = decoded['originalUrl'];

    if (id is! String || id.isEmpty) {
      throw const FormatException('O ID do GIF salvo é inválido.');
    }

    if (title is! String) {
      throw const FormatException('O título do GIF salvo é inválido.');
    }

    if (previewUrl is! String || previewUrl.isEmpty) {
      throw const FormatException('A URL de preview do GIF salvo é inválida.');
    }

    if (originalUrl is! String || originalUrl.isEmpty) {
      throw const FormatException('A URL original do GIF salvo é inválida.');
    }

    return Gif(
      id: id,
      title: title,
      previewUrl: previewUrl,
      originalUrl: originalUrl,
    );
  }
}