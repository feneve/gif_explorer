import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:gif_explorer/app/app_module.dart';
import 'package:gif_explorer/app/app_widget.dart';
import 'package:gif_explorer/app/core/themes/theme_controller.dart';


void main() {
  usePathUrlStrategy();
  runApp(
    ModularApp(
      module: appModule,
      initialRoute: "/bottom-menu/explorer",
      provide: (s) =>s.addListenable<ThemeController>(
        ThemeController.new,
        (controller) => controller,
        (controller) => controller.dispose() 
        ),
      child:  const AppWidget())
  );
}