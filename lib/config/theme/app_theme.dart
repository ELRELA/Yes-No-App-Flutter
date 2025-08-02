import 'package:flutter/material.dart';

const Color _customcolor = Color(0xFF49149F);
const List<Color> _colorthemes = [
  _customcolor,
  Colors.blue,
  Colors.teal,
  Colors.green,
  Colors.yellow,
  Colors.orange,
  Colors.pink,
];

class AppTheme {
  final int selectedColor;

  AppTheme({this.selectedColor = 0}) : assert(selectedColor >= 0 && selectedColor<_colorthemes.length-1, 'Los colores tienen un rango para elegir');

  ThemeData theme() {
    return ThemeData(useMaterial3: true, colorSchemeSeed: _colorthemes[selectedColor]);
  }
}
