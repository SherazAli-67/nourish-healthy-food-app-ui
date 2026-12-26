import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nourish_healthy_food_app_ui/constants/number_constant.dart';

class PillCtaButton extends StatelessWidget {
  final String label;
  final String icon;
  final Color backgroundColor;
  final TextStyle textStyle;
  final VoidCallback onTap;

  const PillCtaButton({super.key, required this.label, required this.icon, required this.backgroundColor, required this.textStyle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(color: backgroundColor, borderRadius: .circular(NumberConstant.pillButtonRadius)),
        padding: .symmetric(horizontal: NumberConstant.pillButtonHorizontalPadding, vertical: NumberConstant.pillButtonVerticalPadding),
        child: Row(
          mainAxisSize: .min,
          spacing: NumberConstant.pillButtonGap,
          children: [
            Text(label, style: textStyle),
            SvgPicture.asset(icon),
          ],
        ),
      ),
    );
  }
}
