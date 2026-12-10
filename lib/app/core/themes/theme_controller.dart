import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/services/reactive/reactive_controller.dart';
import 'package:gif_explorer/app/core/services/theme_preference_service.dart';
import 'package:gif_explorer/app/core/themes/theme_state.dart';

class ThemeController extends ReactiveController<ThemeState> {
  ThemeController(this._preferenceService)
      : super(ThemeState(themeMode: ThemeMode.dark));

  final IThemePreferenceService _preferenceService;

  Future<void> initialize({bool? localIsDarkMode}) async {
    bool? savedIsDarkMode;

    try {
      savedIsDarkMode = await _preferenceService.loadIsDarkMode();
    } catch (error) {
      debugPrint('Não foi possível carregar o tema do Firestore: $error');

      // Se Firestore falhar, preserva a preferência local antiga, se houver.
      if (localIsDarkMode != null) {
        emit(
          ThemeState(
            themeMode:
                localIsDarkMode ? ThemeMode.dark : ThemeMode.light,
          ),
        );
      }
      return;
    }

    // Migra a escolha local antiga somente se ainda não existir valor remoto.
    if (savedIsDarkMode == null && localIsDarkMode != null) {
      try {
        await _preferenceService.saveIsDarkMode(localIsDarkMode);
      } catch (error) {
        debugPrint('Não foi possível migrar o tema para o Firestore: $error');
      }
    }

    final isDark = savedIsDarkMode ?? localIsDarkMode;

    // Sem preferência local ou remota, conserva o padrão dark.
    if (isDark == null) return;

    emit(
      ThemeState(
        themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      ),
    );
  }

  Future<void> toggleTheme() {
    final nextMode = state.themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;

    return setThemeMode(nextMode);
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    if (themeMode == ThemeMode.system) {
      throw ArgumentError('O aplicativo aceita apenas tema claro ou escuro.');
    }

    final isDark = themeMode == ThemeMode.dark;

    // Atualiza a interface depois que o Firestore confirmar a gravação.
    await _preferenceService.saveIsDarkMode(isDark);
    emit(ThemeState(themeMode: themeMode));
  }
}