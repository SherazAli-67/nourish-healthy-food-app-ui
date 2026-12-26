import 'package:material_ui/material_ui.dart';
import 'package:nourish_healthy_food_app_ui/constants/string_const.dart';
import 'package:nourish_healthy_food_app_ui/core/app_colors.dart';

class AppTextStyles {
  static const logoSage = TextStyle(fontFamily: StringConst.cormorantFontFamily, fontWeight: .w600, fontSize: 34, height: 1, color: AppColors.sageGreen);
  static const logoDark = TextStyle(fontFamily: StringConst.cormorantFontFamily, fontWeight: .w600, fontSize: 34, height: 1, color: AppColors.darkGreen);
  static const onboardingTitleLight = TextStyle(fontFamily: StringConst.cormorantFontFamily, fontWeight: .w600, fontSize: 57, height: 1, color: AppColors.whiteColor);
  static const onboardingTitleDark = TextStyle(fontFamily: StringConst.cormorantFontFamily, fontWeight: .w600, fontSize: 57, height: 0.83, color: AppColors.darkGreen);
  static const onboardingDescriptionSage = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w500, fontSize: 18, color: AppColors.sageGreen);
  static const onboardingDescriptionDark = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w500, fontSize: 18, color: AppColors.darkGreen80);
  static const pillButtonDark = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w500, fontSize: 16, color: AppColors.darkGreen);
  static const pillButtonLight = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w500, fontSize: 16, color: AppColors.whiteColor);
  static const greeting = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w500, fontSize: 30, color: AppColors.darkGreen);
  static const todaysPick = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w400, fontSize: 18, color: AppColors.darkGreen);
  static const sectionTitle = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w500, fontSize: 18, color: AppColors.darkGreen);
  static const recipeTitle = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w500, fontSize: 18, color: AppColors.darkGreen);
  static const recipeMeta = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w400, fontSize: 16, color: AppColors.mutedGreen);
  static const filterChip = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w500, fontSize: 14, color: AppColors.darkGreen);
  static const seeAll = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w400, fontSize: 14, color: AppColors.darkGreen);
  static const goalTitle = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w500, fontSize: 18, color: AppColors.darkGreen);
  static const goalProgress = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w400, fontSize: 14, color: AppColors.darkGreen70);
  static const navActive = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w500, fontSize: 16, color: AppColors.whiteColor);
  static const navInactive = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w500, fontSize: 16, color: AppColors.mutedGreen);
  static const placeholderTitle = TextStyle(fontFamily: StringConst.manropeFontFamily, fontWeight: .w500, fontSize: 30, color: AppColors.darkGreen);
}
