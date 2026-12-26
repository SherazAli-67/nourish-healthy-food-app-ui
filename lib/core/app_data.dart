import 'package:nourish_healthy_food_app_ui/constants/string_const.dart';
import 'package:nourish_healthy_food_app_ui/core/app_colors.dart';
import 'package:nourish_healthy_food_app_ui/core/app_textstyles.dart';
import 'package:nourish_healthy_food_app_ui/core/asset_res.dart';
import 'package:nourish_healthy_food_app_ui/core/models/bottom_nav_item_model.dart';
import 'package:nourish_healthy_food_app_ui/core/models/goal_model.dart';
import 'package:nourish_healthy_food_app_ui/core/models/onboarding_page_model.dart';
import 'package:nourish_healthy_food_app_ui/core/models/recipe_model.dart';

class AppData {
  static const onboardingPages = [
    OnboardingPageModel(backgroundImage: AssetRes.onboarding1Bg, title: StringConst.onboarding1Title, description: StringConst.onboarding1Description, buttonLabel: StringConst.exploreRecipes, arrowIcon: AssetRes.icArrowRight, backgroundColor: AppColors.darkGreen, logoColor: AppColors.sageGreen, isCentered: true, logoStyle: AppTextStyles.logoSage, titleStyle: AppTextStyles.onboardingTitleLight, descriptionStyle: AppTextStyles.onboardingDescriptionSage, buttonTextStyle: AppTextStyles.pillButtonDark, buttonColor: AppColors.sageGreen),
    OnboardingPageModel(backgroundImage: AssetRes.onboarding2Bg, title: StringConst.onboarding2Title, description: StringConst.onboarding2Description, buttonLabel: StringConst.getStarted, arrowIcon: AssetRes.icArrowRightLight, backgroundColor: AppColors.onboarding2Background, logoColor: AppColors.darkGreen, isCentered: false, logoStyle: AppTextStyles.logoDark, titleStyle: AppTextStyles.onboardingTitleDark, descriptionStyle: AppTextStyles.onboardingDescriptionDark, buttonTextStyle: AppTextStyles.pillButtonLight, buttonColor: AppColors.darkGreen),
  ];

  static const recipes = [
    RecipeModel(title: StringConst.recipeGreenPowerBowl, image: AssetRes.recipeGreenPowerBowl, time: StringConst.recipeGreenPowerTime, calories: StringConst.recipeGreenPowerCalories),
    RecipeModel(title: StringConst.recipeLemonBroccoli, image: AssetRes.recipeLemonBroccoli, time: StringConst.recipeLemonBroccoliTime, calories: StringConst.recipeLemonBroccoliCalories),
  ];

  static const filters = [StringConst.filterHighProtein, StringConst.filterVegan, StringConst.filterLowCarb, StringConst.filterGlutenFree];

  static const goals = [
    GoalModel(title: StringConst.eatHealthy, progressLabel: StringConst.eatHealthyProgress, progress: 4 / 7, icon: AssetRes.icGoal),
  ];

  static const bottomNavItems = [
    BottomNavItemModel(label: StringConst.navHome, icon: AssetRes.icHome),
    BottomNavItemModel(label: StringConst.navExplore, icon: AssetRes.icExplore),
    BottomNavItemModel(label: StringConst.navFavorites, icon: AssetRes.icFavorites),
    BottomNavItemModel(label: StringConst.navProfile, icon: AssetRes.icProfile),
  ];
}
