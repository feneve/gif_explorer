import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/modules/bottom_menu/presentation/pages/app_shell_page.dart';
import 'package:gif_explorer/app/modules/explorer/explorer_module.dart';
import 'package:gif_explorer/app/modules/viewer/viewer_module.dart';

final appModule = createModule(
  register: (c) {
    c.route(
      
      '/',
      child: (context, state) => const AppShellPage(),
      children: (children) {
        children
          ..module(explorerModulo)
          ..module(viewerModule);
      },
    );
  },
);
