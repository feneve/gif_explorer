import 'package:gif_explorer/app/core/services/localization/language_state.dart';
import 'package:gif_explorer/app/core/services/reactive/reactive_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageController extends ReactiveController<LanguageState> {
  LanguageController(this._preferences) : super(const LanguageState());

  static const String _preferenceKey = 'app_locale';

  final SharedPreferences _preferences;

  void initialize() {
    final savedCode = _preferences.getString(_preferenceKey);
    emit(
      LanguageState(language: AppLanguage.fromCode(savedCode)),
    );
  }

  Future<void> setLanguage(AppLanguage language) async {
    if (state.language == language) return;

    emit(LanguageState(language: language));
    await _preferences.setString(_preferenceKey, language.code);
  }
}
