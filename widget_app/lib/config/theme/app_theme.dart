import 'package:flutter/material.dart';

class AppTheme {
  static bool isDarkMode = false;

  static final List<Color> customColors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.orange,
    Colors.purple,
  ];

  static int selectedColorIndex = 0;

  static ThemeData getTheme() {
    return ThemeData(
      brightness: isDarkMode ? Brightness.dark : Brightness.light,
      colorSchemeSeed: customColors[selectedColorIndex],
      useMaterial3: true,
    );
  }

  static void switchTheme() {
    isDarkMode = !isDarkMode;
  }

  static void changeColor(int index) {
    selectedColorIndex = index;
  }
}
