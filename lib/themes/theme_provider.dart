import 'package:cuahang_food/themes/dark_mode.dart';
import 'package:cuahang_food/themes/light_mode.dart';
import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  ThemeData _themeData = lightMode;

  ThemeData get themeData => _themeData;

  bool get isDarkMode => _themeData == darkMode;

  set themData (ThemeData themData){
    _themeData = themData;
    notifyListeners();
  }
  void toggleTheme(){
    if (_themeData == lightMode){
      themData = darkMode;
    } else{
      themData =lightMode;
    }
  }
}