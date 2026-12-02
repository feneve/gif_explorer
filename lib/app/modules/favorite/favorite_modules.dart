import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/modules/favorite/favorite_bindings.dart';
import 'package:gif_explorer/app/modules/favorite/favorite_routes.dart';

final favoriteModule = createModule(
  path: '/favorite',
  register: (c){
    registerFavoriteBindings(c);
    registerFavoriteRoutes(c);
  }
);


