import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Hafizai oyunu ana tema konfigürasyonu
class AppTheme {
  /// Ana tema (dark theme)
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      colorScheme: AppColors.colorScheme,
      useMaterial3: true,
      
      // Scaffold arka planı - tamamen şeffaf
      scaffoldBackgroundColor: Colors.transparent,
      
      // AppBar tema - tamamen şeffaf
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(
          color: AppColors.iconDefault,
          size: 24,
        ),
      ),
      
      // Icon tema
      iconTheme: const IconThemeData(
        color: AppColors.iconDefault,
        size: 24,
      ),
      
      // Text tema
      textTheme: const TextTheme(
        // Başlıklar
        headlineLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 32,
          fontWeight: FontWeight.bold,
          fontFamily: 'Roboto',
        ),
        headlineMedium: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 28,
          fontWeight: FontWeight.w600,
          fontFamily: 'Roboto',
        ),
        headlineSmall: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 24,
          fontWeight: FontWeight.w500,
          fontFamily: 'Roboto',
        ),
        
        // Body text
        bodyLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 16,
          fontFamily: 'Roboto',
        ),
        bodyMedium: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
          fontFamily: 'Roboto',
        ),
        bodySmall: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 12,
          fontFamily: 'Roboto',
        ),
        
        // Labels
        labelLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          fontFamily: 'Roboto',
        ),
        labelMedium: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 12,
          fontFamily: 'Roboto',
        ),
        labelSmall: TextStyle(
          color: AppColors.textDisabled,
          fontSize: 10,
          fontFamily: 'Roboto',
        ),
      ),
      
      // Elevated Button tema
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonBackground,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      
      // Icon Button tema
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          backgroundColor: AppColors.buttonBackground,
          foregroundColor: AppColors.iconDefault,
          disabledForegroundColor: AppColors.iconDisabled,
          padding: const EdgeInsets.all(8),
        ),
      ),
      
      // Card tema
      cardTheme: CardThemeData(
        color: AppColors.backgroundSecondary,
        elevation: 4,
        shadowColor: AppColors.shadowMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(8),
      ),
      
      // Dialog tema
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.backgroundSecondary,
        titleTextStyle: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        contentTextStyle: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      
      // Input decoration tema
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.backgroundSecondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.gridBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.gridBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.iconSelected, width: 2),
        ),
        labelStyle: const TextStyle(color: AppColors.textSecondary),
        hintStyle: const TextStyle(color: AppColors.textDisabled),
      ),
      
      // Progress indicator tema
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.iconSelected,
        linearTrackColor: AppColors.backgroundSecondary,
      ),
      
      // Divider tema
      dividerTheme: const DividerThemeData(
        color: AppColors.gridBorder,
        thickness: 1,
        space: 1,
      ),
      
      // Page transitions tema
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
  
  /// Özel widget stilleri
  static BoxDecoration get backgroundGradient {
    return const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.backgroundPrimary,
          AppColors.backgroundPrimary, // Sadece tek renk
        ],
      ),
    );
  }
  
  static BoxDecoration get cardDecoration {
    return BoxDecoration(
      color: AppColors.backgroundSecondary,
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(
          color: AppColors.shadowMedium,
          blurRadius: 8,
          offset: Offset(0, 4),
        ),
      ],
    );
  }
  
  static BoxDecoration get diceDecoration {
    return BoxDecoration(
      color: AppColors.diceWhite,
      borderRadius: BorderRadius.circular(4),
      border: Border.all(color: AppColors.gridBorder, width: 1),
      boxShadow: const [
        BoxShadow(
          color: AppColors.shadowLight,
          blurRadius: 4,
          offset: Offset(0, 2),
        ),
      ],
    );
  }
  
  static BoxDecoration get selectedDiceDecoration {
    return BoxDecoration(
      color: AppColors.diceWhite,
      borderRadius: BorderRadius.circular(4),
      border: Border.all(color: AppColors.iconSelected, width: 2),
      boxShadow: const [
        BoxShadow(
          color: AppColors.diceHighlight,
          blurRadius: 8,
          offset: Offset(0, 0),
        ),
      ],
    );
  }
  
  static BoxDecoration get alertBorderDecoration {
    return BoxDecoration(
      border: Border.all(color: AppColors.alertBorder, width: 3),
      borderRadius: BorderRadius.circular(8),
    );
  }
} 