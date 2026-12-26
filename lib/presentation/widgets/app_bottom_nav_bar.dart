import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nourish_healthy_food_app_ui/constants/number_constant.dart';
import 'package:nourish_healthy_food_app_ui/core/app_colors.dart';
import 'package:nourish_healthy_food_app_ui/core/app_data.dart';
import 'package:nourish_healthy_food_app_ui/core/app_textstyles.dart';

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelected;

  const AppBottomNavBar({super.key, required this.currentIndex, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppColors.darkGreen, borderRadius: .vertical(top: .circular(NumberConstant.bottomNavTopRadius))),
      padding: .symmetric(horizontal: NumberConstant.bottomNavHorizontalPadding, vertical: NumberConstant.bottomNavVerticalPadding),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            for (var i = 0; i < AppData.bottomNavItems.length; i++) _buildNavItem(index: i),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({required int index}) {
    final item = AppData.bottomNavItems[index];
    final isActive = currentIndex == index;
    final color = isActive ? AppColors.whiteColor : AppColors.mutedGreen;
    return GestureDetector(
      onTap: () => onSelected(index),
      behavior: .opaque,
      child: Column(
        mainAxisSize: .min,
        spacing: NumberConstant.bottomNavItemGap,
        children: [
          Padding(
            padding: .all(NumberConstant.bottomNavIconPadding),
            child: SvgPicture.asset(item.icon, colorFilter: .mode(color, .srcIn)),
          ),
          Text(item.label, style: isActive ? AppTextStyles.navActive : AppTextStyles.navInactive),
        ],
      ),
    );
  }
}
