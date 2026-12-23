import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:gif_explorer/app/app_module.dart';
import 'package:gif_explorer/app/app_widget.dart';
import 'package:gif_explorer/app/core/services/localization/language_controller.dart';
import 'package:gif_explorer/app/core/services/theme_preference_service.dart';
import 'package:gif_explorer/app/core/themes/theme_controller.dart';
import 'package:gif_explorer/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final auth = FirebaseAuth.instance;

  if (auth.currentUser == null) {
    await auth.signInAnonymously();
  }

  final preferences = await SharedPreferences.getInstance();

  final themePreferenceService = ThemePreferenceService(
    auth: auth,
    firestore: FirebaseFirestore.instance,
  );

  final themeController = ThemeController(themePreferenceService);

  // Migra a preferência de tema que estava no SharedPreferences, se houver.
  await themeController.initialize(
    localIsDarkMode: preferences.getBool('theme_mode'),
  );

  final languageController = LanguageController(preferences)..initialize();

  runApp(
    ModularApp(
      module: createAppModule(preferences),
      initialRoute: '/bottom-menu/explorer',
      provide: (s) {
        s
          ..add<IThemePreferenceService>(
            () => themePreferenceService,
          )
          ..addListenable<ThemeController>(
            () => themeController,
            (controller) => controller,
            (controller) => controller.dispose(),
          )
          ..addListenable<LanguageController>(
            () => languageController,
            (controller) => controller,
            (controller) => controller.dispose(),
          );
      },
      child: const AppWidget(),
    ),
  );
}