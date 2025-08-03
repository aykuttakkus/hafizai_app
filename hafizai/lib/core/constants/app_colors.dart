import 'package:flutter/material.dart';

/// Hafizai oyunu renk paleti
class AppColors {
  // Ana Renk Paleti
  static const Color primary = Color(0xFF000739); // Ana renk
  static const Color backgroundPrimary = Color(0xFF000739); // Yeni arka plan
  static const Color backgroundSecondary = Color(0xFF000739); // Yeni arka plan
  static const Color backgroundSplash = Color(0xFF000739); // Splash ekranı

  // Zar Renkleri (Siyah-Beyaz)
  static const Color diceBlack = Color(0xFF000000); // Tam siyah
  static const Color diceWhite = Color(0xFFFFFFFF); // Tam beyaz
  static const Color diceGray = Color(0xFF808080); // Orta gri (placeholder için)

  // UI Element Renkleri
  static const Color iconDefault = Color(0xFFFFFFFF); // Beyaz ikonlar
  static const Color iconDisabled = Color(0x80FFFFFF); // Saydamlaştırılmış (50% opacity)
  static const Color iconHighlight = Color(0xFFE0E0E0); // Vurgu rengi
  static const Color iconSelected = Color(0xFFFFC107); // Seçili zar vurgusu

  // Timer ve Uyarı Renkleri  
  static const Color timerNormal = Color(0xFFFFFFFF); // Normal timer
  static const Color timerWarning = Color(0xFFFF6B6B); // Son 10 saniye uyarısı
  static const Color alertBorder = Color(0xFFFF4444); // Kırmızı yanıp sönen çerçeve

  // Text Renkleri
  static const Color textPrimary = Color(0xFFFFFFFF); // Ana metin
  static const Color textSecondary = Color(0xFFB0B0B0); // İkincil metin
  static const Color textDisabled = Color(0xFF707070); // Devre dışı metin

  // Button Renkleri
  static const Color buttonBackground = Color(0x00FFFFFF); // Şeffaf buton arka planı
  static const Color buttonPressed = Color(0x20FFFFFF); // Basıldığında hafif beyaz
  static const Color buttonDisabled = Color(0x40808080); // Devre dışı buton

  // Game Grid Renkleri
  static const Color gridBackground = Color(0xFF3A3F4B); // Grid arka planı
  static const Color gridBorder = Color(0xFF4A4F5B); // Grid sınırları
  static const Color diceHighlight = Color(0x40FFC107); // Son seçili zar vurgusu

  // Success/Error Renkleri
  static const Color success = Color(0xFF4CAF50); // Başarı
  static const Color error = Color(0xFFFF5252); // Hata
  static const Color warning = Color(0xFFFF9800); // Uyarı
  static const Color info = Color(0xFF2196F3); // Bilgi

  // Shadow ve Overlay Renkleri
  static const Color shadowLight = Color(0x20000000); // Hafif gölge
  static const Color shadowMedium = Color(0x40000000); // Orta gölge
  static const Color shadowDark = Color(0x60000000); // Koyu gölge
  static const Color overlayLight = Color(0x80000000); // Overlay (pause menü)

  // Gradient Renkleri
  static const List<Color> backgroundGradient = [
    Color(0xFF434854),
    Color(0xFF3A3F4B),
  ];

  static const List<Color> alertGradient = [
    Color(0xFFFF4444),
    Color(0xFFFF6B6B),
  ];

  // Material Color Scheme
  static const ColorScheme colorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF434854),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFFFFC107),
    onSecondary: Color(0xFF000000),
    error: Color(0xFFFF5252),
    onError: Color(0xFFFFFFFF),
    surface: Color(0xFF3A3F4B),
    onSurface: Color(0xFFFFFFFF),
    surfaceContainerHighest: Color(0xFF4A4F5B),
    outline: Color(0xFF808080),
  );

  // Opacity Levels
  static const double opacityDisabled = 0.3;
  static const double opacityMedium = 0.6;
  static const double opacityHigh = 0.8;
  static const double opacityFull = 1.0;

  // Animation Colors
  static const Color animationStart = Color(0x00FFFFFF);
  static const Color animationEnd = Color(0xFFFFFFFF);
} 