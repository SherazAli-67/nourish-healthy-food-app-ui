import 'package:material_ui/material_ui.dart';

class OnboardingPageModel {
  final String backgroundImage;
  final String title;
  final String description;
  final String buttonLabel;
  final String arrowIcon;
  final Color backgroundColor;
  final Color logoColor;
  final bool isCentered;
  final TextStyle logoStyle;
  final TextStyle titleStyle;
  final TextStyle descriptionStyle;
  final TextStyle buttonTextStyle;
  final Color buttonColor;

  const OnboardingPageModel({required this.backgroundImage, required this.title, required this.description, required this.buttonLabel, required this.arrowIcon, required this.backgroundColor, required this.logoColor, required this.isCentered, required this.logoStyle, required this.titleStyle, required this.descriptionStyle, required this.buttonTextStyle, required this.buttonColor});
}
