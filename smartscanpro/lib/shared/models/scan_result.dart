/// Modèle de données pour les résultats de scan
library;

/// Type de résultat
enum ScanType { translation, pdf }

/// Classe représentant un résultat de scan ou une action
class ScanResult {
  final String id;
  final String content;
  final String? translatedContent;
  final ScanType type;
  final DateTime timestamp;
  final String? filePath; // Pour les PDF
  final String? sourceLanguage;
  final String? targetLanguage;

  ScanResult({
    required this.id,
    required this.content,
    required this.type,
    required this.timestamp,
    this.translatedContent,
    this.filePath,
    this.sourceLanguage,
    this.targetLanguage,
  });

  /// Convertir en Map pour le stockage JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'content': content,
      'translatedContent': translatedContent,
      'type': type.index,
      'timestamp': timestamp.toIso8601String(),
      'filePath': filePath,
      'sourceLanguage': sourceLanguage,
      'targetLanguage': targetLanguage,
    };
  }

  /// Créer depuis une Map (restauration depuis JSON)
  factory ScanResult.fromJson(Map<String, dynamic> json) {
    return ScanResult(
      id: json['id'],
      content: json['content'],
      translatedContent: json['translatedContent'],
      type: ScanType.values[json['type']],
      timestamp: DateTime.parse(json['timestamp']),
      filePath: json['filePath'],
      sourceLanguage: json['sourceLanguage'],
      targetLanguage: json['targetLanguage'],
    );
  }
}
