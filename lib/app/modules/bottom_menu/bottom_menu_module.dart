import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/modules/bottom_menu/bottom_menu_routes.dart';

final bottaoMenuModulo = createModule(
  path: '/',

register: (c){
  registerBotaoMenuRoutes(c);
  
}
 
) ;