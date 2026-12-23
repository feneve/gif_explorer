import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/core/services/localization/language_controller.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';
import 'package:gif_explorer/app/core/themes/theme_controller.dart';
import 'package:gif_explorer/app/modules/bottom_menu/presentation/widget/app_shell_app_bar.dart';
import 'package:gif_explorer/app/modules/bottom_menu/presentation/widget/app_shell_bottom_navigation.dart';

class AppShellPage extends StatefulWidget {
  const AppShellPage({super.key});

  @override
  State<AppShellPage> createState() => _AppShellPageState();
}

class _AppShellPageState extends State<AppShellPage> {
  static const List<String> _routes = [
    '/bottom-menu/explorer',
    '/bottom-menu/favorite',
  ];

  final _outletKey = GlobalKey<RouterOutletState>();

  @override
  Widget build(BuildContext context) {
    final themeController = context.watch<ThemeController>();
    final languageController = context.watch<LanguageController>();
    final colors = Theme.of(context).extension<AppColors>()!;
    final isDark = themeController.state.themeMode == ThemeMode.dark;

    // O destaque é derivado da rota atual, não guardado separadamente.
    final currentPath = context.routeState().uri.path;
    final routeIndex = _routes.indexWhere(
      (route) => currentPath == route || currentPath.startsWith('$route/'),
    );
    final selectedIndex = routeIndex < 0 ? 0 : routeIndex;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppShellAppBar(
        isDark: isDark,
        language: languageController.state.language,
        onLanguageChanged: languageController.setLanguage,
        onToggleTheme: themeController.toggleTheme,
      ),
      body: RouterOutlet(key: _outletKey),
      bottomNavigationBar: AppShellBottomNavigation(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          _outletKey.currentState?.navigate(_routes[index]);
        },
      ),
    );
  }
}
