/// Système de localisation pour SmartScanPro
library;

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Classe de localisation de l'application
class AppLocalizations {
  final Locale locale;
  
  AppLocalizations(this.locale);
  
  // Instance statique pour accès facile
  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }
  
  // Langues supportées
  static const List<Locale> supportedLocales = [
    Locale('fr', 'FR'), // Français
    Locale('en', 'US'), // Anglais
    Locale('ar', 'SA'), // Arabe
  ];
  
  // Map pour stocker les traductions
  late Map<String, String> _localizedStrings;
  
  /// Charger les traductions depuis le fichier JSON
  Future<bool> load() async {
    try {
      // Charger le fichier JSON correspondant à la langue
      String jsonString = await rootBundle.loadString(
        'assets/localization/${locale.languageCode}.json',
      );
      
      Map<String, dynamic> jsonMap = json.decode(jsonString);
      
      _localizedStrings = jsonMap.map((key, value) {
        return MapEntry(key, value.toString());
      });
      
      return true;
    } catch (e) {
      debugPrint('Erreur lors du chargement des traductions: $e');
      return false;
    }
  }
  
  /// Obtenir une traduction par clé
  String translate(String key) {
    return _localizedStrings[key] ?? key;
  }
  
  /// Raccourci pour translate
  String t(String key) => translate(key);
  
  // Getters pour les traductions courantes
  String get appName => translate('app_name');
  String get welcome => translate('welcome');
  String get home => translate('home');
  String get settings => translate('settings');
  String get history => translate('history');
  
  String get qrScanner => translate('qr_scanner');
  String get scanQrCode => translate('scan_qr_code');
  String get scanResult => translate('scan_result');
  String get noQrDetected => translate('no_qr_detected');
  String get scanning => translate('scanning');
  String get scanSuccess => translate('scan_success');
  
  String get imageToPdf => translate('image_to_pdf');
  String get selectImages => translate('select_images');
  String get createPdf => translate('create_pdf');
  String get pdfCreated => translate('pdf_created');
  String get noImagesSelected => translate('no_images_selected');
  
  String get translation => translate('translation');
  String get translate_ => translate('translate');
  String get sourceLanguage => translate('source_language');
  String get targetLanguage => translate('target_language');
  String get enterText => translate('enter_text');
  String get translationResult => translate('translation_result');
  String get french => translate('french');
  String get english => translate('english');
  String get arabic => translate('arabic');
  
  String get theme => translate('theme');
  String get lightMode => translate('light_mode');
  String get darkMode => translate('dark_mode');
  String get language => translate('language');
  
  String get sound => translate('sound');
  String get vibration => translate('vibration');
  String get notifications => translate('notifications');
  String get enableSound => translate('enable_sound');
  String get enableVibration => translate('enable_vibration');
  String get enableNotifications => translate('enable_notifications');
  
  String get save => translate('save');
  String get cancel => translate('cancel');
  String get delete => translate('delete');
  String get confirm => translate('confirm');
  String get close => translate('close');
  String get ok => translate('ok');
  
  String get error => translate('error');
  String get success => translate('success');
  String get warning => translate('warning');
  String get info => translate('info');
  
  String get cameraPermission => translate('camera_permission');
  String get storagePermission => translate('storage_permission');
  String get permissionDenied => translate('permission_denied');
  String get grantPermission => translate('grant_permission');
  
  String get noHistory => translate('no_history');
  String get clearHistory => translate('clear_history');
  String get confirmClearHistory => translate('confirm_clear_history');
  
  String get appDescription => translate('app_description');
  String get features => translate('features');
  String get featureQr => translate('feature_qr');
  String get featurePdf => translate('feature_pdf');
  String get featureTranslation => translate('feature_translation');
  String get featureHistory => translate('feature_history');
  
  String get getStarted => translate('get_started');
  String get learnMore => translate('learn_more');
  
  String get share => translate('share');
  String get copy => translate('copy');
  String get copied => translate('copied');
  
  String get selectFromGallery => translate('select_from_gallery');
  String get takePhoto => translate('take_photo');
  
  String get processing => translate('processing');
  String get pleaseWait => translate('please_wait');
  
  String get about => translate('about');
  String get version => translate('version');
  String get developer => translate('developer');
  String get contact => translate('contact');
}

/// Delegate pour les localisations
class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();
  
  @override
  bool isSupported(Locale locale) {
    return ['fr', 'en', 'ar'].contains(locale.languageCode);
  }
  
  @override
  Future<AppLocalizations> load(Locale locale) async {
    AppLocalizations localizations = AppLocalizations(locale);
    await localizations.load();
    return localizations;
  }
  
  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
