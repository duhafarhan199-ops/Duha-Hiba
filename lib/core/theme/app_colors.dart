import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ======================
  // Base
  // ======================
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // ======================
  // Gray (Neutral)
  // ======================
  static const Color gray25 = Color(0xFFF9FAFB);
  static const Color gray50 = Color(0xFFF2F4F7);
  static const Color gray100 = Color(0xFFE4E7EC);
  static const Color gray200 = Color(0xFFD0D5DD);
  static const Color gray300 = Color(0xFFB7C0CB);
  static const Color gray400 = Color(0xFF98A2B3);
  static const Color gray500 = Color(0xFF667085);
  static const Color gray600 = Color(0xFF475467);
  static const Color gray700 = Color(0xFF344054);
  static const Color gray800 = Color(0xFF1D2939);
  static const Color gray900 = Color(0xFF101828);

  // ======================
  // Brand Purple (Figma)
  // ======================
  static const Color purple = Color(0xFF7A5AF8); // outline/border

  // Gradient stops
  static const Color gradTop = Color(0xFFA787FF);
  static const Color gradBottom = Color(0xFF4F1ED8);

  // Extra shades (اختياري)
  static const Color purpleLight = Color(0xFF9B8AFB);
  static const Color purpleDark = Color(0xFF3B17B3);

  // ======================
  // Success / Error / Warning
  // ======================
  static const Color green500 = Color(0xFF12B76A);
  static const Color red500 = Color(0xFFF04438);
  static const Color yellow500 = Color(0xFFF79009);

  // ======================
  // Semantic shortcuts
  // ======================
  static const Color pageBg = gray25;
  static const Color card = white;

  // Borders
  static const Color border = gray200;
  static const Color borderPurple = purple;

  // Text
  static const Color textPrimary = gray900;
  static const Color textSecondary = gray600;
  static const Color textMuted = gray500;

  // Primary
  static const Color primary = purple;

  /// Hover/Pressed (ما عنا purple600/700، فبنستخدم درجات جاهزة عندك)
  static const Color primaryHover = purpleDark;
  static const Color primaryPressed = gradBottom;

  // States
  static const Color success = green500;
  static const Color danger = red500;
  static const Color warning = yellow500;

  // ======================
  // Gradients
  // ======================
  static const LinearGradient bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [gradTop, gradBottom],
  );

  static const LinearGradient buttonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [gradTop, gradBottom],
  );

  // Shadow
  static const Color shadow = Color(0x1A000000);
}
