import 'package:flutter/foundation.dart';

class OnboardingController extends ChangeNotifier {
  bool isLoading = false;

  Future<void> completeSetup() async {
    isLoading = true;
    notifyListeners();
    await Future<void>.delayed(const Duration(milliseconds: 300));
    isLoading = false;
    notifyListeners();
  }
}
