import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nourish_healthy_food_app_ui/constants/number_constant.dart';
import 'package:nourish_healthy_food_app_ui/constants/string_const.dart';
import 'package:nourish_healthy_food_app_ui/core/app_data.dart';
import 'package:nourish_healthy_food_app_ui/core/models/onboarding_page_model.dart';
import 'package:nourish_healthy_food_app_ui/presentation/providers/onboarding_provider.dart';
import 'package:nourish_healthy_food_app_ui/presentation/widgets/pill_cta_button.dart';
import 'package:nourish_healthy_food_app_ui/routing/router.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OnboardingProvider(),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatelessWidget {
  const _OnboardingView();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OnboardingProvider>();
    return Scaffold(
      body: PageView.builder(
        controller: provider.pageController,
        itemCount: AppData.onboardingPages.length,
        onPageChanged: (index) => context.read<OnboardingProvider>().setPage(index),
        itemBuilder: (ctx, index) => _buildOnboardingPage(context: context, page: AppData.onboardingPages[index], index: index),
      ),
    );
  }

  Widget _buildOnboardingPage({required BuildContext context, required OnboardingPageModel page, required int index}) {
    return Stack(
      children: [
        Positioned.fill(child: Image.asset(page.backgroundImage, fit: .cover)),
        SafeArea(
          child: Padding(
            padding: .fromLTRB(NumberConstant.horizontalPadding, NumberConstant.onboardingTopSpacing, NumberConstant.horizontalPadding, NumberConstant.listBottomPadding),
            child: Align(
              alignment: page.isCentered ? .topCenter : .topLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: NumberConstant.onboardingContentWidth),
                child: Column(
                  crossAxisAlignment: page.isCentered ? .center : .start,
                  spacing: NumberConstant.onboardingSectionGap,
                  children: [
                    Text(StringConst.logo, style: page.logoStyle, textAlign: page.isCentered ? .center : .start),
                    Column(
                      crossAxisAlignment: page.isCentered ? .center : .start,
                      spacing: NumberConstant.onboardingTaglineGap,
                      children: [
                        Text(page.title, style: page.titleStyle, textAlign: page.isCentered ? .center : .start),
                        Text(page.description, style: page.descriptionStyle, textAlign: page.isCentered ? .center : .start),
                      ],
                    ),
                    PillCtaButton(label: page.buttonLabel, icon: page.arrowIcon, backgroundColor: page.buttonColor, textStyle: page.buttonTextStyle, onTap: () => index == 0 ? context.read<OnboardingProvider>().nextPage() : context.go(NamedRoutes.home.routeName)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
