import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Centralised colours, theme and small formatting helpers.
class AppColors {
  static const primary = Color(0xFFC2185B); // deep rose
  static const primaryLight = Color(0xFFF8BBD0);
  static const accent = Color(0xFFAD1457);
  static const background = Color(0xFFFFF7FA);
  static const surface = Colors.white;
  static const textDark = Color(0xFF2D2A32);
  static const textMuted = Color(0xFF8A8591);
  static const success = Color(0xFF2E7D32);
  static const warning = Color(0xFFEF6C00);
}

class AppTheme {
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: 'Roboto',
    );

    return base.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: AppColors.textDark,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFEEE0E6)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFEEE0E6)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    );
  }
}

/// Formats an amount as Sri Lankan Rupees, e.g. "Rs 2,450".
String formatPrice(num value) {
  final f = NumberFormat('#,##0', 'en_US');
  return 'Rs ${f.format(value)}';
}

/// Formats a date as "12 Jun 2026".
String formatDate(DateTime date) => DateFormat('dd MMM yyyy').format(date);

/// Formats a date and time as "12 Jun 2026, 3:45 PM".
String formatDateTime(DateTime date) =>
    DateFormat('dd MMM yyyy, h:mm a').format(date);
