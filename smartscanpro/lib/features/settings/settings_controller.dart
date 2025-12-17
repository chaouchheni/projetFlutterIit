/// Contrôleur pour gérer les paramètres globaux (thème, langue, son)
library;

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/utils/constants.dart';

class SettingsController extends ChangeNotifier {
  // État par défaut
  ThemeMode _themeMode = ThemeMode.system;
  Locale _locale = const Locale('fr'); // Français par défaut
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  bool _notificationsEnabled = true;

  // Getters
  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;
  bool get soundEnabled => _soundEnabled;
  bool get vibrationEnabled => _vibrationEnabled;
  bool get notificationsEnabled => _notificationsEnabled;

  // Constructeur : Charger les préférences au démarrage
  SettingsController() {
    _loadSettings();
  }

  /// Charger les paramètres sauvegardés
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Charger le thème
    final themeString = prefs.getString(StorageKeys.themeMode) ?? 'system';
    if (themeString == 'light') _themeMode = ThemeMode.light;
    else if (themeString == 'dark') _themeMode = ThemeMode.dark;
    else _themeMode = ThemeMode.system;
    
    // Charger la langue
    final langCode = prefs.getString(StorageKeys.language) ?? 'fr';
    _locale = Locale(langCode);
    
    // Charger les autres préférences
    _soundEnabled = prefs.getBool(StorageKeys.soundEnabled) ?? true;
    _vibrationEnabled = prefs.getBool(StorageKeys.vibrationEnabled) ?? true;
    _notificationsEnabled = prefs.getBool(StorageKeys.notificationsEnabled) ?? true;
    
    notifyListeners();
  }

  /// Changer le thème
  Future<void> updateThemeMode(ThemeMode? newThemeMode) async {
    if (newThemeMode == null) return;
    if (newThemeMode == _themeMode) return;

    _themeMode = newThemeMode;
    notifyListeners();
    
    final prefs = await SharedPreferences.getInstance();
    String themeString = 'system';
    if (newThemeMode == ThemeMode.light) themeString = 'light';
    else if (newThemeMode == ThemeMode.dark) themeString = 'dark';
    
    await prefs.setString(StorageKeys.themeMode, themeString);
  }

  /// Changer la langue
  Future<void> updateLocale(Locale newLocale) async {
    if (newLocale == _locale) return;
    
    _locale = newLocale;
    notifyListeners();
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(StorageKeys.language, newLocale.languageCode);
  }

  /// Activer/Désactiver le son
  Future<void> toggleSound(bool value) async {
    _soundEnabled = value;
    notifyListeners();
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(StorageKeys.soundEnabled, value);
  }

  /// Activer/Désactiver la vibration
  Future<void> toggleVibration(bool value) async {
    _vibrationEnabled = value;
    notifyListeners();
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(StorageKeys.vibrationEnabled, value);
  }

  /// Activer/Désactiver les notifications
  Future<void> toggleNotifications(bool value) async {
    _notificationsEnabled = value;
    notifyListeners();
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(StorageKeys.notificationsEnabled, value);
  }
}
