import 'package:flutter/foundation.dart';

class TriggerController extends ChangeNotifier {
  String keyword = '';

  void setKeyword(String value) {
    keyword = value;
    notifyListeners();
  }
}
