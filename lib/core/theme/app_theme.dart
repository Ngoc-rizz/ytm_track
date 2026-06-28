import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.inkBlack,
      cardColor: AppColors.cardSurface,
      primaryColor: AppColors.strongCyan,
      textTheme: TextTheme(
        displayLarge: GoogleFonts.montserrat(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: AppColors.azureMist,
        ),
        headlineMedium: GoogleFonts.montserrat(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.azureMist,
        ),
        bodyLarge: GoogleFonts.montserrat(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: AppColors.azureMist,
        ),
        bodyMedium: GoogleFonts.montserrat(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.azureMist,
        ),
        // Caption/Label (Inter)
        labelSmall: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: AppColors.icyBlue,
        ),
      ),
    );
  }
}
