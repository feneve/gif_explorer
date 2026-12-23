import 'dart:ui';

import 'package:gif_explorer/app/core/services/reactive/reactive_state.dart';

enum AppLanguage {
  pt('pt'),
  en('en');

  const AppLanguage(this.code);

  final String code;

  Locale get locale => Locale(code);

  static AppLanguage fromCode(String? code) {
    return code == en.code ? en : pt;
  }
}

class LanguageState extends ReactiveState {
  final AppLanguage language;

  const LanguageState({this.language = AppLanguage.pt});

  Locale get locale => language.locale;
}
