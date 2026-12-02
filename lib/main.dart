import 'package:flutter/widgets.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/app_module.dart';
import 'package:gif_explorer/app/app_widget.dart';
import 'package:gif_explorer/app/core/themes/theme_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
Future<void> main() async {
  usePathUrlStrategy();

  final preferences = await SharedPreferences.getInstance();

  runApp(
    ModularApp(
      module: createAppModule(preferences),
      initialRoute: '/bottom-menu/explorer',
      provide: (s) => s.addListenable<ThemeController>(
        ThemeController.new,
        (controller) => controller,
        (controller) => controller.dispose(),
      ),
      child: const AppWidget(),
    ),
  );
}