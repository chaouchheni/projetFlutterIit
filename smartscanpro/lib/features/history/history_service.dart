/// Service de gestion de l'historique (scans, pdfs, traductions)
library;

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/utils/constants.dart';
import '../../shared/models/scan_result.dart';

class HistoryService {
  
  /// Sauvegarder un résultat dans l'historique
  Future<void> addToHistory(ScanResult result) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> historyJson = prefs.getStringList(StorageKeys.scanHistory) ?? [];
    
    // Ajouter au début de la liste
    historyJson.insert(0, jsonEncode(result.toJson()));
    
    // Limiter la taille de l'historique (ex: 50 derniers éléments)
    if (historyJson.length > 50) {
      historyJson.removeRange(50, historyJson.length);
    }
    
    await prefs.setStringList(StorageKeys.scanHistory, historyJson);
  }
  
  /// Récupérer tout l'historique
  Future<List<ScanResult>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> historyJson = prefs.getStringList(StorageKeys.scanHistory) ?? [];
    
    try {
      return historyJson
          .map((item) => ScanResult.fromJson(jsonDecode(item)))
          .toList();
    } catch (e) {
      return [];
    }
  }
  
  /// Récupérer l'historique filtré par type
  Future<List<ScanResult>> getHistoryByType(ScanType type) async {
    final all = await getHistory();
    return all.where((item) => item.type == type).toList();
  }
  
  /// Supprimer un élément
  Future<void> deleteItem(String id) async {
    final prefs = await SharedPreferences.getInstance();
    List<ScanResult> history = await getHistory();
    
    history.removeWhere((item) => item.id == id);
    
    final List<String> newHistoryJson = history
        .map((item) => jsonEncode(item.toJson()))
        .toList();
        
    await prefs.setStringList(StorageKeys.scanHistory, newHistoryJson);
  }
  
  /// Effacer tout l'historique
  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(StorageKeys.scanHistory);
  }
}
