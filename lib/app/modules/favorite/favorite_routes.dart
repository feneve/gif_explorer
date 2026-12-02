import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/controller/favorite_controller.dart';
import 'package:gif_explorer/app/modules/favorite/presentation/pages/favorite_page.dart';

void registerFavoriteRoutes(ModularContext c) {
  c.route(
    '/',
    provide: (s) => s.addListenable<FavoriteController>(
      FavoriteController.new,
      (controller) => controller,
      (controller) => controller.dispose(),
    ),
    child: (context, state) => const FavoritePage(),
  );
}