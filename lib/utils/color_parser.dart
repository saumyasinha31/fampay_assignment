import 'dart:ui';
import 'package:flutter/material.dart';

Color parseColor(String? hexColor, {Color fallback = Colors.black}) {
  if (hexColor == null || hexColor.isEmpty) return fallback;
  try {
    hexColor = hexColor.toUpperCase().replaceAll("#", "");
    if (hexColor.length == 6) {
      hexColor = "FF$hexColor";
    }
    return Color(int.parse(hexColor, radix: 16));
  } catch (e) {
    debugPrint(" Invalid color format: $hexColor");
    return fallback;
  }
}
