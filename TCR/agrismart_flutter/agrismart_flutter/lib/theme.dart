import 'package:flutter/material.dart';

/// Couleurs reprises de page.css (design_2).
abstract final class AppColors {
  static const earth = Color(0xFF1B4332);
  static const earthDark = Color(0xFF0F2A20);
  static const ochre = Color(0xFFC9841A);
  static const cream = Color(0xFFF9F5EC);
  static const leaf = Color(0xFF4ADE80);
  static const soil = Color(0xFF3D2B1F);
  static const soilLight = Color(0xFF6B5B4E);
  static const danger = Color(0xFFDC2626);
  static const success = Color(0xFF16A34A);
}

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: AppColors.earth).copyWith(
    primary: AppColors.earth,
    secondary: AppColors.ochre,
    surface: AppColors.cream,
    onSurface: AppColors.soil,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.cream,
    appBarTheme: const AppBarTheme(backgroundColor: AppColors.earth, foregroundColor: Colors.white),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.earthDark,
      indicatorColor: AppColors.leaf.withValues(alpha: 0.18),
      iconTheme: WidgetStateProperty.resolveWith((states) =>
          IconThemeData(color: states.contains(WidgetState.selected) ? AppColors.leaf : Colors.white54)),
      labelTextStyle: WidgetStateProperty.resolveWith((states) => TextStyle(
          fontSize: 11, color: states.contains(WidgetState.selected) ? AppColors.leaf : Colors.white54)),
    ),
  );
}
