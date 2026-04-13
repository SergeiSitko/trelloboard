import 'package:flutter/material.dart';

/// Общие цвета приложения (светлая тема).
abstract final class AppColors {
  AppColors._();

  static const Color kanbanColumnBlue = Color(0xFFE3EDF5);
  static const Color kanbanColumnMint = Color(0xFFE5F0E8);
  static const Color kanbanColumnLavender = Color(0xFFEDE8F2);
  static const Color kanbanColumnSand = Color(0xFFF2EDE6);

  static const List<Color> kanbanColumnTints = [
    kanbanColumnBlue,
    kanbanColumnMint,
    kanbanColumnLavender,
    kanbanColumnSand,
  ];
}
