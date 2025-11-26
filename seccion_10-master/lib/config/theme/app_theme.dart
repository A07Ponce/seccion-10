import 'package:flutter/material.dart';

const colorList = <Color>[
  Color(0xFF00DFA2),
  Color(0xFF9B5DE5),
  Color(0xFF0F4C75),
  Color(0xFF00FF9D),
  Color(0xFF6A00F4),
  Color(0xFF8B0000),
  Color(0xFFE4C590),
  Color(0xFF708090),
  Color(0xFF7EE5DA),
];

class AppTheme {
  final int selectedColor;

  AppTheme({this.selectedColor = 0})
    : assert(selectedColor >= 0, 'Selected color must be greater then 0'),
      assert(
        selectedColor < colorList.length,
        'Selected color must be less or equal than ${colorList.length - 1}',
      );

  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: colorList[selectedColor],
    appBarTheme: const AppBarTheme(centerTitle: false),
  );
}
