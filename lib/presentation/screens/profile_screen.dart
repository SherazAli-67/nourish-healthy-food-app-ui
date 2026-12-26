import 'package:material_ui/material_ui.dart';
import 'package:nourish_healthy_food_app_ui/constants/string_const.dart';
import 'package:nourish_healthy_food_app_ui/core/app_colors.dart';
import 'package:nourish_healthy_food_app_ui/core/app_textstyles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.homeBackground,
      body: SafeArea(child: Center(child: Text(StringConst.profilePlaceholder, style: AppTextStyles.placeholderTitle))),
    );
  }
}
