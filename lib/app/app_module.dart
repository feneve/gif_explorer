import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/modules/bottom_menu/bottom_menu_module.dart';
import 'package:gif_explorer/app/modules/viewer/viewer_module.dart';

final appModule = createModule(
  register: (c) {
    c.module(bottaoMenuModulo);
    c.module(viewerModule);
  },
);
