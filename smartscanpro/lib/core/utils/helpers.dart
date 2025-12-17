/// Fonctions utilitaires pour l'application SmartScanPro
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:vibration/vibration.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'constants.dart';

/// Classe utilitaire pour les fonctionnalités audio et vibration
class FeedbackHelper {
  static final AudioPlayer _audioPlayer = AudioPlayer();
  
  /// Jouer un son
  static Future<void> playSound(String soundPath) async {
    final prefs = await SharedPreferences.getInstance();
    final soundEnabled = prefs.getBool(StorageKeys.soundEnabled) ?? true;
    
    if (soundEnabled) {
      try {
        await _audioPlayer.play(AssetSource(soundPath.replaceFirst('assets/', '')));
      } catch (e) {
        debugPrint('Erreur lors de la lecture du son: $e');
      }
    }
  }
  
  /// Déclencher une vibration
  static Future<void> vibrate({int duration = 100}) async {
    final prefs = await SharedPreferences.getInstance();
    final vibrationEnabled = prefs.getBool(StorageKeys.vibrationEnabled) ?? true;
    
    if (vibrationEnabled) {
      final hasVibrator = await Vibration.hasVibrator() ?? false;
      if (hasVibrator) {
        await Vibration.vibrate(duration: duration);
      }
    }
  }
  
  /// Feedback de succès (son + vibration)
  static Future<void> successFeedback() async {
    await Future.wait([
      playSound(AssetPaths.successSound),
      vibrate(duration: 100),
    ]);
  }
  
  /// Feedback d'erreur (son + vibration)
  static Future<void> errorFeedback() async {
    await Future.wait([
      playSound(AssetPaths.errorSound),
      vibrate(duration: 200),
    ]);
  }
  
  /// Feedback de scan (son + vibration)
  static Future<void> scanFeedback() async {
    await Future.wait([
      playSound(AssetPaths.scanSound),
      vibrate(duration: 50),
    ]);
  }
}

/// Classe utilitaire pour les dialogues et snackbars
class DialogHelper {
  /// Afficher un snackbar de succès
  static void showSuccess(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadius),
        ),
        duration: const Duration(seconds: 3),
      ),
    );
    FeedbackHelper.successFeedback();
  }
  
  /// Afficher un snackbar d'erreur
  static void showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadius),
        ),
        duration: const Duration(seconds: 3),
      ),
    );
    FeedbackHelper.errorFeedback();
  }
  
  /// Afficher un dialogue de confirmation
  static Future<bool> showConfirmDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Confirmer',
    String cancelText = 'Annuler',
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusLarge),
        ),
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(confirmText),
          ),
        ],
      ),
    );
    return result ?? false;
  }
  
  /// Afficher un dialogue de chargement
  static void showLoadingDialog(BuildContext context, {String? message}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusLarge),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            if (message != null) ...[
              const SizedBox(height: 16),
              Text(message),
            ],
          ],
        ),
      ),
    );
  }
}

/// Classe utilitaire pour le formatage
class FormatHelper {
  /// Formater une date
  static String formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
  
  /// Formater une heure
  static String formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }
  
  /// Formater une date et heure
  static String formatDateTime(DateTime dateTime) {
    return '${formatDate(dateTime)} ${formatTime(dateTime)}';
  }
  
  /// Formater la taille d'un fichier
  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(2)} KB';
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }
}

/// Classe utilitaire pour la validation
class ValidationHelper {
  /// Valider une URL
  static bool isValidUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return uri.hasScheme && (uri.scheme == 'http' || uri.scheme == 'https');
    } catch (e) {
      return false;
    }
  }
  
  /// Valider un email
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }
}
