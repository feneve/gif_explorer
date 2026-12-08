import 'package:shared_preferences/shared_preferences.dart';

abstract class IThemePreferenceServise {
  bool? loadIsDarkMode();
  Future<void> saveIsDarkMode(bool isDark);
}

class ThemePreferenceService implements IThemePreferenceServise {
  final SharedPreferences _preferences;
  ThemePreferenceService({required this._preferences});

  static const String _themeModeKey = 'theme_mode';

  @override
  bool? loadIsDarkMode() {
    return _preferences.getBool(_themeModeKey);
  }

  @override
  Future<void> saveIsDarkMode(bool isDark) async {
    final wasSaved = await _preferences.setBool(_themeModeKey, isDark);

    if (!wasSaved) {
      throw StateError('Não foi possivel salvar a preferencia de tema');
    }
  }
}
