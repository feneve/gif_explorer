import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gif_explorer/app/app_module.dart';
import 'package:gif_explorer/app/app_widget.dart';
import 'package:gif_explorer/app/core/themes/theme_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  usePathUrlStrategy();

  final preferences = await SharedPreferences.getInstance();

  runApp(
    ModularApp(
      module: appModule,
      initialRoute: '/bottom-menu/explorer',
      provide: (s) {
        s
          ..add<SharedPreferences>(() => preferences)
          ..addListenable<ThemeController>(
            ThemeController.new,
            (controller) => controller,
            (controller) => controller.dispose(),
          );
      },
      child: const AppWidget(),
    ),
  );
}