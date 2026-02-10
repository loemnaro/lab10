import 'package:flutter/material.dart';

class ColorProvider extends ChangeNotifier {
  Color _favoriteColor = Colors.blue;

  Color get favoriteColor => _favoriteColor;

  void setColor(Color color) {
    _favoriteColor = color;
    notifyListeners(); // update all listening pages
  }
}