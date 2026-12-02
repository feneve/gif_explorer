import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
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
      appBar: AppBar(
        backgroundColor: colors.surface,
        foregroundColor: colors.text,
        title: const Text('GIF Explorer'),
        actions: [
          IconButton(
            tooltip: isDark ? 'Mudar para tema claro' : 'Mudar para tema escuro',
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
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
        ],
      ),
    );
  }
}