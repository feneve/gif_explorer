// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `GIF Explorer`
  String get appTitle {
    return Intl.message('GIF Explorer', name: 'appTitle', desc: '', args: []);
  }

  /// `Explorar`
  String get navExplore {
    return Intl.message('Explorar', name: 'navExplore', desc: '', args: []);
  }

  /// `Favoritos`
  String get navFavorite {
    return Intl.message('Favoritos', name: 'navFavorite', desc: '', args: []);
  }

  /// `Mudar para tema claro`
  String get themeToggleToLight {
    return Intl.message(
      'Mudar para tema claro',
      name: 'themeToggleToLight',
      desc: '',
      args: [],
    );
  }

  /// `Mudar para tema escuro`
  String get themeToggleToDark {
    return Intl.message(
      'Mudar para tema escuro',
      name: 'themeToggleToDark',
      desc: '',
      args: [],
    );
  }

  /// `Alterar idioma`
  String get languageTooltip {
    return Intl.message(
      'Alterar idioma',
      name: 'languageTooltip',
      desc: '',
      args: [],
    );
  }

  /// `Português`
  String get languagePortuguese {
    return Intl.message(
      'Português',
      name: 'languagePortuguese',
      desc: '',
      args: [],
    );
  }

  /// `English`
  String get languageEnglish {
    return Intl.message('English', name: 'languageEnglish', desc: '', args: []);
  }

  /// `Tentar novamente`
  String get retry {
    return Intl.message('Tentar novamente', name: 'retry', desc: '', args: []);
  }

  /// `Buscar GIFs...`
  String get searchHint {
    return Intl.message(
      'Buscar GIFs...',
      name: 'searchHint',
      desc: '',
      args: [],
    );
  }

  /// `Categorias`
  String get categoriesTitle {
    return Intl.message(
      'Categorias',
      name: 'categoriesTitle',
      desc: '',
      args: [],
    );
  }

  /// `Ver tudo`
  String get seeAll {
    return Intl.message('Ver tudo', name: 'seeAll', desc: '', args: []);
  }

  /// `🔥 Em alta`
  String get categoryTrending {
    return Intl.message(
      '🔥 Em alta',
      name: 'categoryTrending',
      desc: '',
      args: [],
    );
  }

  /// `😀 Engraçado`
  String get categoryFunny {
    return Intl.message(
      '😀 Engraçado',
      name: 'categoryFunny',
      desc: '',
      args: [],
    );
  }

  /// `❤️ Amor`
  String get categoryLove {
    return Intl.message('❤️ Amor', name: 'categoryLove', desc: '', args: []);
  }

  /// `🎮 Games`
  String get categoryGaming {
    return Intl.message('🎮 Games', name: 'categoryGaming', desc: '', args: []);
  }

  /// `Em alta`
  String get feedTrending {
    return Intl.message('Em alta', name: 'feedTrending', desc: '', args: []);
  }

  /// `Categoria: {query}`
  String feedCategory(String query) {
    return Intl.message(
      'Categoria: $query',
      name: 'feedCategory',
      desc: '',
      args: [query],
    );
  }

  /// `Desenvolvido por GIPHY`
  String get poweredByGiphy {
    return Intl.message(
      'Desenvolvido por GIPHY',
      name: 'poweredByGiphy',
      desc: '',
      args: [],
    );
  }

  /// `Nenhum GIF encontrado.`
  String get emptyGifs {
    return Intl.message(
      'Nenhum GIF encontrado.',
      name: 'emptyGifs',
      desc: '',
      args: [],
    );
  }

  /// `Não foi possível carregar os GIFs.`
  String get loadGifsError {
    return Intl.message(
      'Não foi possível carregar os GIFs.',
      name: 'loadGifsError',
      desc: '',
      args: [],
    );
  }

  /// `Digite um termo para buscar.`
  String get searchEmptyQueryError {
    return Intl.message(
      'Digite um termo para buscar.',
      name: 'searchEmptyQueryError',
      desc: '',
      args: [],
    );
  }

  /// `A busca pode ter no máximo 50 caracteres.`
  String get searchTooLongError {
    return Intl.message(
      'A busca pode ter no máximo 50 caracteres.',
      name: 'searchTooLongError',
      desc: '',
      args: [],
    );
  }

  /// `Verifique sua conexão e tente novamente.`
  String get networkError {
    return Intl.message(
      'Verifique sua conexão e tente novamente.',
      name: 'networkError',
      desc: '',
      args: [],
    );
  }

  /// `A resposta recebida não estava no formato esperado.`
  String get invalidResponseError {
    return Intl.message(
      'A resposta recebida não estava no formato esperado.',
      name: 'invalidResponseError',
      desc: '',
      args: [],
    );
  }

  /// `Ocorreu um erro inesperado. Tente novamente.`
  String get unexpectedError {
    return Intl.message(
      'Ocorreu um erro inesperado. Tente novamente.',
      name: 'unexpectedError',
      desc: '',
      args: [],
    );
  }

  /// `Minha Coleção`
  String get collectionTitle {
    return Intl.message(
      'Minha Coleção',
      name: 'collectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Ordenar favoritos`
  String get sortFavoritesTooltip {
    return Intl.message(
      'Ordenar favoritos',
      name: 'sortFavoritesTooltip',
      desc: '',
      args: [],
    );
  }

  /// `Mais recentes primeiro`
  String get sortNewestFirst {
    return Intl.message(
      'Mais recentes primeiro',
      name: 'sortNewestFirst',
      desc: '',
      args: [],
    );
  }

  /// `Ordem padrão`
  String get sortDefault {
    return Intl.message(
      'Ordem padrão',
      name: 'sortDefault',
      desc: '',
      args: [],
    );
  }

  /// `Todos`
  String get filterAll {
    return Intl.message('Todos', name: 'filterAll', desc: '', args: []);
  }

  /// `Adicionados recentemente`
  String get filterRecentlyAdded {
    return Intl.message(
      'Adicionados recentemente',
      name: 'filterRecentlyAdded',
      desc: '',
      args: [],
    );
  }

  /// `Você ainda não tem GIFs favoritos.`
  String get emptyFavorites {
    return Intl.message(
      'Você ainda não tem GIFs favoritos.',
      name: 'emptyFavorites',
      desc: '',
      args: [],
    );
  }

  /// `Não foi possível carregar os favoritos.`
  String get loadFavoritesError {
    return Intl.message(
      'Não foi possível carregar os favoritos.',
      name: 'loadFavoritesError',
      desc: '',
      args: [],
    );
  }

  /// `Remover dos favoritos`
  String get removeFavoriteTooltip {
    return Intl.message(
      'Remover dos favoritos',
      name: 'removeFavoriteTooltip',
      desc: '',
      args: [],
    );
  }

  /// `Não foi possível remover este GIF.`
  String get removeFavoriteError {
    return Intl.message(
      'Não foi possível remover este GIF.',
      name: 'removeFavoriteError',
      desc: '',
      args: [],
    );
  }

  /// `Este GIF não está nos favoritos.`
  String get favoriteNotFoundError {
    return Intl.message(
      'Este GIF não está nos favoritos.',
      name: 'favoriteNotFoundError',
      desc: '',
      args: [],
    );
  }

  /// `Link do GIF copiado.`
  String get linkCopied {
    return Intl.message(
      'Link do GIF copiado.',
      name: 'linkCopied',
      desc: '',
      args: [],
    );
  }

  /// `GIF adicionado aos favoritos.`
  String get favoriteAdded {
    return Intl.message(
      'GIF adicionado aos favoritos.',
      name: 'favoriteAdded',
      desc: '',
      args: [],
    );
  }

  /// `GIF removido dos favoritos.`
  String get favoriteRemoved {
    return Intl.message(
      'GIF removido dos favoritos.',
      name: 'favoriteRemoved',
      desc: '',
      args: [],
    );
  }

  /// `Voltar`
  String get backTooltip {
    return Intl.message('Voltar', name: 'backTooltip', desc: '', args: []);
  }

  /// `Favoritar`
  String get addFavoriteTooltip {
    return Intl.message(
      'Favoritar',
      name: 'addFavoriteTooltip',
      desc: '',
      args: [],
    );
  }

  /// `Compartilhar`
  String get shareTooltip {
    return Intl.message(
      'Compartilhar',
      name: 'shareTooltip',
      desc: '',
      args: [],
    );
  }

  /// `GIF sem título`
  String get untitledGif {
    return Intl.message(
      'GIF sem título',
      name: 'untitledGif',
      desc: '',
      args: [],
    );
  }

  /// `Compartilhar GIF`
  String get shareGifButton {
    return Intl.message(
      'Compartilhar GIF',
      name: 'shareGifButton',
      desc: '',
      args: [],
    );
  }

  /// `Copiar link`
  String get copyLinkButton {
    return Intl.message(
      'Copiar link',
      name: 'copyLinkButton',
      desc: '',
      args: [],
    );
  }

  /// `Adicionar aos favoritos`
  String get addToFavoritesButton {
    return Intl.message(
      'Adicionar aos favoritos',
      name: 'addToFavoritesButton',
      desc: '',
      args: [],
    );
  }

  /// `Remover dos favoritos`
  String get removeFromFavoritesButton {
    return Intl.message(
      'Remover dos favoritos',
      name: 'removeFromFavoritesButton',
      desc: '',
      args: [],
    );
  }

  /// `Não foi possível verificar o favorito.`
  String get checkFavoriteError {
    return Intl.message(
      'Não foi possível verificar o favorito.',
      name: 'checkFavoriteError',
      desc: '',
      args: [],
    );
  }

  /// `Não foi possível remover dos favoritos.`
  String get removeFavoriteActionError {
    return Intl.message(
      'Não foi possível remover dos favoritos.',
      name: 'removeFavoriteActionError',
      desc: '',
      args: [],
    );
  }

  /// `Não foi possível adicionar aos favoritos.`
  String get addFavoriteActionError {
    return Intl.message(
      'Não foi possível adicionar aos favoritos.',
      name: 'addFavoriteActionError',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'pt'),
      Locale.fromSubtags(languageCode: 'en'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
