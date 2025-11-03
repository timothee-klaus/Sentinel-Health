import 'package:flutter/material.dart';

/// Palette de couleurs de l'application Sentinel Health
/// Basée sur les maquettes Stitch avec des tons pastels apaisants
class AppColors {
  AppColors._(); // Private constructor pour empêcher l'instanciation

  // ========== COULEURS PRIMAIRES ==========
  
  /// Vert menthe principal (boutons, accents)
  static const Color primaryGreen = Color(0xFF5CE1B4);
  static const Color primaryGreenLight = Color(0xFF7FEBC9);
  static const Color primaryGreenDark = Color(0xFF4BC9A0);
  static const Color primaryGreenDarker = Color.fromARGB(255, 163, 255, 217);
  
  /// Bleu ciel (boutons secondaires, liens)
  static const Color primaryBlue = Color(0xFF6ECBF5);
  static const Color primaryBlueLight = Color(0xFF8ED8F8);
  static const Color primaryBlueDark = Color(0xFF4FB8E8);
  
  /// Violet doux (onboarding, accents)
  static const Color primaryPurple = Color(0xFFA78BFA);
  static const Color primaryPurpleLight = Color(0xFFC4B5FD);
  static const Color primaryPurpleDark = Color(0xFF8B5CF6);

  // ========== COULEURS SECONDAIRES ==========
  
  /// Pêche/Corail (illustrations, cartes)
  static const Color secondaryPeach = Color(0xFFFFB8A8);
  static const Color secondaryPeachLight = Color(0xFFFFCFC4);
  
  /// Jaune crème (arrière-plans doux)
  static const Color secondaryYellow = Color(0xFFFFF4D6);
  static const Color secondaryYellowLight = Color(0xFFFFF9E6);
  
  /// Rose poudré (alertes douces)
  static const Color secondaryPink = Color(0xFFFFC7E3);
  static const Color secondaryPinkLight = Color(0xFFFFE0F0);

  // ========== COULEURS PAR INDICATEUR ==========
  
  /// Sommeil (violet doux)
  static const Color sleepColor = Color(0xFFB695F8);
  static const Color sleepColorLight = Color(0xFFD4C4F9);
  
  /// Activité physique (orange doux)
  static const Color activityColor = Color(0xFFFFA970);
  static const Color activityColorLight = Color(0xFFFFCBA3);
  
  /// Nutrition (vert menthe)
  static const Color nutritionColor = Color(0xFF5CE1B4);
  static const Color nutritionColorLight = Color(0xFF8EECC9);
  
  /// Hydratation (bleu ciel)
  static const Color hydrationColor = Color(0xFF6ECBF5);
  static const Color hydrationColorLight = Color(0xFFA3DFFB);
  
  /// Stress & Humeur (rose/violet)
  static const Color moodColor = Color(0xFFFF9CCE);
  static const Color moodColorLight = Color(0xFFFFCCE5);

  // ========== LIGHT MODE ==========
  
  /// Arrière-plans Light
  static const Color lightBackground = Color(0xFFFAFAFA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color.fromARGB(255, 245, 245, 245);
  
  /// Textes Light
  static const Color lightTextPrimary = Color(0xFF1A1A1A);
  static const Color lightTextSecondary = Color(0xFF757575);
  static const Color lightTextTertiary = Color(0xFFBDBDBD);
  
  /// Bordures & Dividers Light
  static const Color lightBorder = Color(0xFFE0E0E0);
  static const Color lightDivider = Color(0xFFEEEEEE);
  
  /// États Light
  static const Color lightSuccess = Color(0xFF4CAF50);
  static const Color lightWarning = Color(0xFFFFA726);
  static const Color lightError = Color(0xFFEF5350);
  static const Color lightInfo = Color(0xFF42A5F5);

  // ========== DARK MODE ==========
  
  /// Arrière-plans Dark
  static const Color darkBackground = Color(0xFF1A1A2E);
  static const Color darkSurface = Color(0xFF252540);
  static const Color darkCard = Color(0xFF2D2D4A);
  
  /// Textes Dark
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFB0B0C3);
  static const Color darkTextTertiary = Color(0xFF70707F);
  
  /// Bordures & Dividers Dark
  static const Color darkBorder = Color(0xFF3A3A52);
  static const Color darkDivider = Color(0xFF2D2D40);
  
  /// États Dark
  static const Color darkSuccess = Color(0xFF66BB6A);
  static const Color darkWarning = Color(0xFFFFB74D);
  static const Color darkError = Color(0xFFEF5350);
  static const Color darkInfo = Color(0xFF42A5F5);

  // ========== DÉGRADÉS ==========
  
  /// Dégradé du splash screen (light)
  static const LinearGradient splashGradientLight = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFE3F2FD), // Bleu clair
      Color(0xFFF3E5F5), // Violet clair
      Color(0xFFFCE4EC), // Rose clair
    ],
  );
  
  /// Dégradé du splash screen (dark)
  static const LinearGradient splashGradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1A1A2E),
      Color(0xFF16213E),
      Color(0xFF0F3460),
    ],
  );
  
  /// Dégradé pour les cartes de score
  static const LinearGradient scoreGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF5CE1B4),
      Color(0xFF6ECBF5),
    ],
  );
  
  /// Dégradé onboarding illustration
  static const LinearGradient illustrationGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF2D5F5D),
      Color(0xFF4A8F8C),
      Color(0xFFB8D4C8),
    ],
  );

  // ========== OMBRES ==========
  
  /// Ombre légère pour cartes (light mode)
  static List<BoxShadow> lightCardShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];
  
  /// Ombre légère pour cartes (dark mode)
  static List<BoxShadow> darkCardShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.3),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];
  
  /// Ombre pour boutons primaires
  static List<BoxShadow> buttonShadow = [
    BoxShadow(
      color: primaryGreen.withOpacity(0.3),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  // ========== EMOJIS / MOODS ==========
  
  /// Couleurs pour les emojis d'humeur
  static const Color moodVeryBad = Color(0xFFEF5350);    // 😢
  static const Color moodBad = Color(0xFFFFA726);        // 😟
  static const Color moodNeutral = Color(0xFFFFEB3B);   // 😐
  static const Color moodGood = Color(0xFF66BB6A);       // 🙂
  static const Color moodVeryGood = Color(0xFF4CAF50);   // 😊

  // ========== COULEURS GRAPHIQUES ==========
  
  /// Couleurs pour les graphiques (tendances)
  static const List<Color> chartColors = [
    Color(0xFF5CE1B4), // Vert menthe
    Color(0xFF6ECBF5), // Bleu ciel
    Color(0xFFB695F8), // Violet
    Color(0xFFFFA970), // Orange
    Color(0xFFFF9CCE), // Rose
  ];
  
  /// Couleur de fond des graphiques (light)
  static const Color chartBackgroundLight = Color(0xFFF8F9FA);
  
  /// Couleur de fond des graphiques (dark)
  static const Color chartBackgroundDark = Color(0xFF252540);

  // ========== HELPERS ==========
  
  /// Retourne la couleur selon l'indicateur de santé
  static Color getIndicatorColor(String indicator) {
    switch (indicator.toLowerCase()) {
      case 'sleep':
      case 'sommeil':
        return sleepColor;
      case 'activity':
      case 'activité':
      case 'activite':
        return activityColor;
      case 'nutrition':
      case 'alimentation':
        return nutritionColor;
      case 'hydration':
      case 'hydratation':
        return hydrationColor;
      case 'mood':
      case 'stress':
      case 'humeur':
        return moodColor;
      default:
        return primaryGreen;
    }
  }
  
  /// Retourne la couleur selon le score (0-100)
  static Color getScoreColor(double score) {
    if (score >= 80) return lightSuccess;
    if (score >= 60) return moodGood;
    if (score >= 40) return lightWarning;
    return lightError;
  }
}