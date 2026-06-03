import 'package:flutter/material.dart';

class AppColors {
  // Colores ultra-vibrantes estilo infantil
  static const Color lightBlue = Color(0xFF4FC3F7);
  static const Color deepBlue = Color(0xFF0288D1);
  static const Color yellow = Color(0xFFFFEB3B);
  static const Color orange = Color(0xFFFF9800);
  static const Color pink = Color(0xFFF06292);
  static const Color green = Color(0xFF8BC34A);
  static const Color purple = Color(0xFFBA68C8);
  static const Color white = Colors.white;
  static const Color black = Color(0xFF212121);
  static const Color grey = Colors.grey;
  
  // Gradientes para fondos
  static const LinearGradient mainGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF81D4FA), Color(0xFF4FC3F7)],
  );
}
