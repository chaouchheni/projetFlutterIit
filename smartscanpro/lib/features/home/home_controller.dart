/// Contrôleur de l'écran d'accueil
library;

import 'package:flutter/material.dart';

class HomeController extends ChangeNotifier {
  // Index de la navigation actuelle
  int _currentIndex = 0;
  
  // Getter pour l'index actuel
  int get currentIndex => _currentIndex;
  
  /// Mettre à jour l'index sélectionné
  void setIndex(int index) {
    if (_currentIndex != index) {
      _currentIndex = index;
      notifyListeners();
    }
  }
}
