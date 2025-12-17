/// Service de traduction utilisant ML Kit
library;

import 'package:google_mlkit_translation/google_mlkit_translation.dart';
import 'package:flutter/foundation.dart';

class TranslationService {
  final Map<String, OnDeviceTranslator> _translators = {};

  /// Traduire un texte
  Future<String> translate({
    required String text,
    required String sourceLanguage, // Code (ex: 'fr')
    required String targetLanguage, // Code (ex: 'en')
  }) async {
    if (text.isEmpty) return "";
    if (kIsWeb) return "Traduction non disponible sur Web (Demo seulement)";
    
    // Déterminer les codes de langue ML Kit
    final sourceLang = _getTranslateLanguage(sourceLanguage);
    final targetLang = _getTranslateLanguage(targetLanguage);
    
    if (sourceLang == null || targetLang == null) {
      throw Exception("Langue non supportée");
    }

    try {
      // Créer ou récupérer le traducteur
      final key = '${sourceLang.bcpCode}_${targetLang.bcpCode}';
      
      if (!_translators.containsKey(key)) {
        // Préparer le traducteur
        final translator = OnDeviceTranslator(
          sourceLanguage: sourceLang,
          targetLanguage: targetLang,
        );
        _translators[key] = translator;
      }
      
      // Traduire
      final result = await _translators[key]!.translateText(text);
      return result;
    } catch (e) {
      debugPrint("Erreur traduction: $e");
      rethrow;
    }
  }

  /// Gérer le téléchargement des modèles
  Future<bool> downloadModel(String languageCode) async {
    if (kIsWeb) return true;
    final lang = _getTranslateLanguage(languageCode);
    if (lang == null) return false;
    
    final modelManager = OnDeviceTranslatorModelManager();
    try {
      final bool isDownloaded = await modelManager.isModelDownloaded(lang.bcpCode);
      if (!isDownloaded) {
        debugPrint("Téléchargement du modèle $languageCode...");
        return await modelManager.downloadModel(lang.bcpCode);
      }
      return true;
    } catch (e) {
      debugPrint("Erreur téléchargement modèle: $e");
      return false;
    }
  }

  /// Helper pour mapper nos codes string vers l'enum de ML Kit
  TranslateLanguage? _getTranslateLanguage(String code) {
    // Nettoyer le code (ex: 'fr_FR' -> 'fr')
    final simpleCode = code.split('_').first.toLowerCase();
    
    switch (simpleCode) {
      case 'fr': return TranslateLanguage.french;
      case 'en': return TranslateLanguage.english;
      case 'ar': return TranslateLanguage.arabic;
      // Ajoutez d'autres langues si nécessaire
      default: return null;
    }
  }
  
  void dispose() {
    for (var translator in _translators.values) {
      translator.close();
    }
    _translators.clear();
  }
}
