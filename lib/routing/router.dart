import 'package:go_router/go_router.dart';
import 'package:nourish_healthy_food_app_ui/presentation/screens/onboarding_screen.dart';

GoRouter router = GoRouter(
  initialLocation: NamedRoutes.onboarding.routeName,
  routes: [
    GoRoute(path: NamedRoutes.onboarding.routeName, builder: (ctx, child) => OnboardingScreen())
  ],

);

enum NamedRoutes {
  onboarding('/onboarding');

  final String routeName;
  const NamedRoutes(this.routeName);
}