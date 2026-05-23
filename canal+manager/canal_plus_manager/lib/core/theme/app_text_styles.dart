import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static final displayLarge = GoogleFonts.inter(
    fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -0.5,
    color: AppColors.textPrimary,
  );
  static final displayMedium = GoogleFonts.inter(
    fontSize: 24, fontWeight: FontWeight.w700, letterSpacing: -0.3,
    color: AppColors.textPrimary,
  );
  static final headlineLarge = GoogleFonts.inter(
    fontSize: 20, fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );
  static final headlineMedium = GoogleFonts.inter(
    fontSize: 18, fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );
  static final titleLarge = GoogleFonts.inter(
    fontSize: 16, fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );
  static final bodyLarge = GoogleFonts.inter(
    fontSize: 15, fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );
  static final bodyMedium = GoogleFonts.inter(
    fontSize: 14, fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );
  static final labelLarge = GoogleFonts.inter(
    fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.1,
  );
  static final kpiNumber = GoogleFonts.jetBrainsMono(
    fontSize: 28, fontWeight: FontWeight.w700, letterSpacing: -1,
    color: AppColors.textPrimary,
  );
}
