
import 'package:flutter/material.dart';

class BottomBarProvider extends ChangeNotifier {
  int selectedIndex = 0;

  void onItemTapped(int index) {
    if (selectedIndex != index) {
      selectedIndex = index;
      notifyListeners();
    }
  }
}
