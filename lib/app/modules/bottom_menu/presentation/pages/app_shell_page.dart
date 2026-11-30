import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:gif_explorer/app/core/themes/app_colors.dart';
import 'package:gif_explorer/app/core/themes/theme_controller.dart';

class AppShellPage extends StatelessWidget {
  const AppShellPage({super.key});

  List<String> get _routes => ['/bottom-menu/explorer'];

  @override
  Widget build(BuildContext context) {
    final themeController = context.watch<ThemeController>();
    final colors = Theme.of(context).extension<AppColors>()!;
    final isDark = themeController.state.themeMode == ThemeMode.dark;
  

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
              isDark ? Icons.light_mode : Icons.dark_mode,
              color: colors.text,
            ),
          ),
        ],
      ),
      body: const RouterOutlet(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0, // Temporário; depois acompanhará a rota ativa.
        onDestinationSelected: (index) => context.navigate(_routes[index]),
         
          
        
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