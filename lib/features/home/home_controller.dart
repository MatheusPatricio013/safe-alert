import 'package:flutter/foundation.dart';

class HomeController extends ChangeNotifier {
  bool isListening = false;

  void toggleListening() {
    isListening = !isListening;
    notifyListeners();
  }
}
