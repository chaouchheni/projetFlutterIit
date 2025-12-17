/// Constantes globales de l'application SmartScanPro
library;

import 'package:flutter/material.dart';

/// Couleurs principales de l'application
class AppColors {
  // Couleurs principales
  static const Color primaryColor = Color(0xFF6C63FF);
  static const Color secondaryColor = Color(0xFF4CAF50);
  static const Color accentColor = Color(0xFFFF6B6B);
  
  // Couleurs de fond
  static const Color lightBackground = Color(0xFFF5F7FA);
  static const Color darkBackground = Color(0xFF1A1A2E);
  
  // Couleurs de texte
  static const Color lightText = Color(0xFF2D3436);
  static const Color darkText = Color(0xFFECF0F1);
  
  // Couleurs de carte
  static const Color lightCard = Colors.white;
  static const Color darkCard = Color(0xFF16213E);
  
  // Couleurs de succès/erreur
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE74C3C);
  static const Color warning = Color(0xFFF39C12);
  static const Color info = Color(0xFF3498DB);
}

/// Constantes de taille et espacement
class AppSizes {
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;
  
  static const double borderRadius = 12.0;
  static const double borderRadiusLarge = 20.0;
  
  static const double iconSizeSmall = 20.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  static const double iconSizeXLarge = 48.0;
}

/// Constantes de texte
class AppTextStyles {
  static const String fontFamily = 'Roboto';
  
  static const TextStyle heading1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    fontFamily: fontFamily,
  );
  
  static const TextStyle heading2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    fontFamily: fontFamily,
  );
  
  static const TextStyle heading3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    fontFamily: fontFamily,
  );
  
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    fontFamily: fontFamily,
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    fontFamily: fontFamily,
  );
  
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    fontFamily: fontFamily,
  );
}

/// Constantes de durée pour les animations
class AppDurations {
  static const Duration short = Duration(milliseconds: 200);
  static const Duration medium = Duration(milliseconds: 300);
  static const Duration long = Duration(milliseconds: 500);
}

/// Clés de stockage local
class StorageKeys {
  static const String themeMode = 'theme_mode';
  static const String language = 'language';
  static const String soundEnabled = 'sound_enabled';
  static const String vibrationEnabled = 'vibration_enabled';
  static const String notificationsEnabled = 'notifications_enabled';
  static const String scanHistory = 'scan_history';
  static const String pdfHistory = 'pdf_history';
}

/// Langues supportées
class SupportedLanguages {
  static const String french = 'fr';
  static const String english = 'en';
  static const String arabic = 'ar';
  
  static const List<String> all = [french, english, arabic];
}

/// Chemins des assets
class AssetPaths {
  static const String soundsPath = 'assets/sounds/';
  static const String imagesPath = 'assets/images/';
  
  // Sons
  static const String scanSound = '${soundsPath}scan.mp3';
  static const String successSound = '${soundsPath}success.mp3';
  static const String errorSound = '${soundsPath}error.mp3';
}
