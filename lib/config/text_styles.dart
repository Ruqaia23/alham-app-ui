import 'package:flutter/material.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle medium(double size, Color color) => TextStyle(
    color: color,
    fontSize: size,
    fontFamily: 'Tajawal',
    fontWeight: FontWeight.w500,
  );

  static TextStyle bold(double size, Color color) => TextStyle(
    color: color,
    fontSize: size,
    fontFamily: 'Tajawal',
    fontWeight: FontWeight.w700,
  );
}