import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/modules/bottom_menu/presentation/pages/app_shell_page.dart';
import 'package:gif_explorer/app/modules/explorer/explorer_module.dart';
import 'package:gif_explorer/app/modules/favorite/favorite_modules.dart';




void registerBotaoMenuRoutes(ModularContext c) {
  c.route(
    '/bottom-menu',
    //redireciona pra "null" quando chama essa rota por causa do guards
   // guards:[ ( RouteState state )=> null],
    child: (context, state) => const AppShellPage(),
    children: (c) {
      c.module(explorerModulo
    
      );
      c.module(favoriteModule);
    

    },
  );
}