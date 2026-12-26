import 'package:go_router/go_router.dart';
import 'package:nourish_healthy_food_app_ui/presentation/screens/explore_screen.dart';
import 'package:nourish_healthy_food_app_ui/presentation/screens/favorites_screen.dart';
import 'package:nourish_healthy_food_app_ui/presentation/screens/home_screen.dart';
import 'package:nourish_healthy_food_app_ui/presentation/screens/main_shell.dart';
import 'package:nourish_healthy_food_app_ui/presentation/screens/onboarding_screen.dart';
import 'package:nourish_healthy_food_app_ui/presentation/screens/profile_screen.dart';

GoRouter router = GoRouter(
  initialLocation: NamedRoutes.onboarding.routeName,
  routes: [
    GoRoute(path: NamedRoutes.onboarding.routeName, builder: (ctx, state) => const OnboardingScreen()),
    StatefulShellRoute.indexedStack(
      builder: (ctx, state, navigationShell) => MainShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.home.routeName, builder: (ctx, state) => const HomeScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.explore.routeName, builder: (ctx, state) => const ExploreScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.favorites.routeName, builder: (ctx, state) => const FavoritesScreen())]),
        StatefulShellBranch(routes: [GoRoute(path: NamedRoutes.profile.routeName, builder: (ctx, state) => const ProfileScreen())]),
      ],
    ),
  ],
);

enum NamedRoutes {
  onboarding('/onboarding'),
  home('/home'),
  explore('/explore'),
  favorites('/favorites'),
  profile('/profile');

  final String routeName;
  const NamedRoutes(this.routeName);
}
