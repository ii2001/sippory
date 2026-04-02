import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sippory/core/router/app_router.dart';

class MainNavigationShell extends StatelessWidget {
  const MainNavigationShell({
    super.key,
    required this.location,
    required this.child,
  });

  final String location;
  final Widget child;

  static const List<String> _paths = [
    AppRoutes.home,
    AppRoutes.liquor,
    AppRoutes.cocktail,
    AppRoutes.record,
    AppRoutes.settings,
  ];

  static const List<String> _titles = [
    'Home',
    'Liquor',
    'Cocktail',
    'Record',
    'Settings',
  ];

  int _selectedIndex() {
    final index = _paths.indexWhere(location.startsWith);
    return index < 0 ? 0 : index;
  }

  void _onTap(BuildContext context, int index) {
    if (index == _selectedIndex()) {
      return;
    }
    context.go(_paths[index]);
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _selectedIndex();

    return Scaffold(
      appBar: AppBar(title: Text(_titles[currentIndex])),
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) => _onTap(context, index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_bar_outlined),
            selectedIcon: Icon(Icons.local_bar),
            label: 'Liquor',
          ),
          NavigationDestination(
            icon: Icon(Icons.emoji_food_beverage_outlined),
            selectedIcon: Icon(Icons.emoji_food_beverage),
            label: 'Cocktail',
          ),
          NavigationDestination(
            icon: Icon(Icons.rate_review_outlined),
            selectedIcon: Icon(Icons.rate_review),
            label: 'Record',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
