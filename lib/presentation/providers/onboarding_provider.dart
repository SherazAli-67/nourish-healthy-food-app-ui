import 'package:material_ui/material_ui.dart';

class OnboardingProvider extends ChangeNotifier {
  final pageController = PageController();
  int currentPage = 0;

  void setPage(int index) {
    currentPage = index;
    notifyListeners();
  }

  void nextPage() => pageController.nextPage(duration: const Duration(milliseconds: 320), curve: Curves.easeInOut);

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
