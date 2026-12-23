import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/core/l10n/generated/l10n.dart';
import 'package:gif_explorer/app/core/services/localization/language_controller.dart';
import 'package:gif_explorer/app/core/services/localization/language_state.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';
import 'package:gif_explorer/app/core/themes/theme_controller.dart';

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
    final l10n = S.of(context);

    // O destaque é derivado da rota atual, não guardado separadamente.
    final currentPath = context.routeState().uri.path;
    final routeIndex = _routes.indexWhere(
      (route) => currentPath == route || currentPath.startsWith('$route/'),
    );
    final selectedIndex = routeIndex < 0 ? 0 : routeIndex;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.surface,
        foregroundColor: colors.text,
        title: Text(l10n.appTitle),
        actions: [
          PopupMenuButton<AppLanguage>(
            tooltip: l10n.languageTooltip,
            icon: Icon(Icons.translate, color: colors.text),
            initialValue: languageController.state.language,
            onSelected: (language) {
              languageController.setLanguage(language);
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: AppLanguage.pt,
                child: Text(l10n.languagePortuguese),
              ),
              PopupMenuItem(
                value: AppLanguage.en,
                child: Text(l10n.languageEnglish),
              ),
            ],
          ),
          IconButton(
            tooltip: isDark
                ? l10n.themeToggleToLight
                : l10n.themeToggleToDark,
            onPressed: themeController.toggleTheme,
            icon: Icon(
              isDark ? Icons.dark_mode : Icons.light_mode,
              color: colors.text,
            ),
          ),
        ],
      ),
      body: RouterOutlet(key: _outletKey),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          _outletKey.currentState?.navigate(_routes[index]);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: l10n.navExplore,
          ),
          NavigationDestination(
            icon: const Icon(Icons.favorite_border),
            selectedIcon: const Icon(Icons.favorite),
            label: l10n.navFavorite,
          ),
        ],
      ),
    );
  }
}
