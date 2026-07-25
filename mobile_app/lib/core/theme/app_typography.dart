import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  static TextStyle displayLg({Color color = AppColors.onSurface}) {
    return GoogleFonts.hankenGrotesk(
      fontSize: 48,
      fontWeight: FontWeight.w800,
      height: 56 / 48,
      letterSpacing: -0.96,
      color: color,
    );
  }

  static TextStyle displayLgMobile({Color color = AppColors.onSurface}) {
    return GoogleFonts.hankenGrotesk(
      fontSize: 32,
      fontWeight: FontWeight.w800,
      height: 40 / 32,
      letterSpacing: -0.32,
      color: color,
    );
  }

  static TextStyle headlineMd({Color color = AppColors.onSurface}) {
    return GoogleFonts.hankenGrotesk(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      height: 32 / 24,
      color: color,
    );
  }

  static TextStyle bodyLg({Color color = AppColors.onSurface}) {
    return GoogleFonts.notoSans(
      fontSize: 18,
      fontWeight: FontWeight.w400,
      height: 28 / 18,
      color: color,
    );
  }

  static TextStyle bodyMd({Color color = AppColors.onSurface}) {
    return GoogleFonts.notoSans(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 24 / 16,
      color: color,
    );
  }

  static TextStyle labelCaps({Color color = AppColors.onSurface}) {
    return GoogleFonts.hankenGrotesk(
      fontSize: 12,
      fontWeight: FontWeight.w700,
      height: 16 / 12,
      letterSpacing: 0.96,
      color: color,
    );
  }

  static TextStyle statsNum({Color color = AppColors.onSurface}) {
    return GoogleFonts.hankenGrotesk(
      fontSize: 20,
      fontWeight: FontWeight.w800,
      height: 24 / 20,
      color: color,
    );
  }
}
