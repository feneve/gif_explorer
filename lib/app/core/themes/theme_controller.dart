import 'package:flutter/material.dart';
import 'package:gif_explorer/app/core/services/reactive/reactive_controller.dart';
import 'package:gif_explorer/app/core/services/theme_preference_service.dart';
import 'package:gif_explorer/app/core/themes/theme_state.dart';

class ThemeController extends ReactiveController<ThemeState> {
  ThemeController(ThemePreferenceService preferenceService)
      : _preferenceService = preferenceService,
        super(
          ThemeState(
            themeMode: preferenceService.loadIsDarkMode() == false
                ? ThemeMode.light
                : ThemeMode.dark,
          ),
        );

  final ThemePreferenceService _preferenceService;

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

    await _preferenceService.saveIsDarkMode(isDark);
    emit(ThemeState(themeMode: themeMode));
  }
}