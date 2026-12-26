import 'package:material_ui/material_ui.dart';
import 'package:nourish_healthy_food_app_ui/constants/string_const.dart';
import 'package:nourish_healthy_food_app_ui/presentation/screens/onboarding_screen.dart';
import 'package:nourish_healthy_food_app_ui/routing/router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: StringConst.appTitle,
      theme: ThemeData(
      ),
      routerConfig: router,
      builder: (ctx, child) => child!,
    );
  }
}
