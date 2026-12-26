import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nourish_healthy_food_app_ui/core/app_colors.dart';
import 'package:nourish_healthy_food_app_ui/presentation/widgets/app_bottom_nav_bar.dart';

class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.homeBackground,
      body: navigationShell,
      bottomNavigationBar: AppBottomNavBar(currentIndex: navigationShell.currentIndex, onSelected: (index) => navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex)),
    );
  }
}
