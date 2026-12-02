import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/controller/favorite_module.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gif_explorer/app/modules/bottom_menu/bottom_menu_module.dart';
import 'package:gif_explorer/app/modules/viewer/viewer_module.dart';

Module createAppModule(SharedPreferences preferences) {
  final preferencesModule = createModule(
    register: (c) {
      c.addInstance<SharedPreferences>(preferences);
    },
  );

  return createModule(
    register: (c) {
      c
        ..module(preferencesModule)
        ..module(bottaoMenuModulo)
        ..module(viewerModule)
        ..module(favoriteModule);
    },
  );
}