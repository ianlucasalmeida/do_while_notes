import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

class AppTheme {
  // Configuração da Fonte Global
  static TextTheme _buildTextTheme(TextTheme base) {
    return GoogleFonts.outfitTextTheme(base);
  }

  // TEMA CLARO
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.mustard,
      scaffoldBackgroundColor: AppColors.scaffoldLight,
      
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.mustard,
        brightness: Brightness.light,
        surface: AppColors.surfaceLight,
      ),

      // CORREÇÃO AQUI: Mudamos de CardTheme para CardThemeData
      cardTheme: CardThemeData( 
        color: AppColors.surfaceLight,
        elevation: 0, 
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24), 
        ),
      ),
      textTheme: _buildTextTheme(ThemeData.light().textTheme),
    );
  }

  // TEMA ESCURO
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.mustard,
      scaffoldBackgroundColor: AppColors.scaffoldDark,
      
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.mustard,
        brightness: Brightness.dark,
        surface: AppColors.surfaceDark,
      ),

      // CORREÇÃO AQUI TAMBÉM
      cardTheme: CardThemeData(
        color: AppColors.surfaceDark,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      textTheme: _buildTextTheme(ThemeData.dark().textTheme),
    );
  }
}