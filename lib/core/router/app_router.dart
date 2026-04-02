import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sippory/presentation/screens/cocktail_screen.dart';
import 'package:sippory/presentation/screens/home_screen.dart';
import 'package:sippory/presentation/screens/liquor_screen.dart';
import 'package:sippory/presentation/screens/record_screen.dart';
import 'package:sippory/presentation/screens/settings_screen.dart';
import 'package:sippory/presentation/widgets/main_navigation_shell.dart';

class AppRoutes {
  const AppRoutes._();

  static const String home = '/home';
  static const String liquor = '/liquor';
  static const String cocktail = '/cocktail';
  static const String record = '/record';
  static const String settings = '/settings';
}

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return MainNavigationShell(
            location: state.uri.toString(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: AppRoutes.home,
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: AppRoutes.liquor,
            builder: (context, state) => const LiquorScreen(),
          ),
          GoRoute(
            path: AppRoutes.cocktail,
            builder: (context, state) => const CocktailScreen(),
          ),
          GoRoute(
            path: AppRoutes.record,
            builder: (context, state) => const RecordScreen(),
          ),
          GoRoute(
            path: AppRoutes.settings,
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
    ],
  );
});
