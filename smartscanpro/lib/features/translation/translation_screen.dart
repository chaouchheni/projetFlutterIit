/// Écran de traduction
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/constants.dart';
import '../../core/utils/helpers.dart';
import '../../shared/widgets/custom_app_bar.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/models/scan_result.dart';
import '../history/history_service.dart';
import 'translation_service.dart';

class TranslationScreen extends StatefulWidget {
  final String? initialText;
  
  const TranslationScreen({super.key, this.initialText});

  @override
  State<TranslationScreen> createState() => _TranslationScreenState();
}

class _TranslationScreenState extends State<TranslationScreen> {
  final TextEditingController _sourceController = TextEditingController();
  final TranslationService _translationService = TranslationService();
  
  String _sourceLanguage = 'fr';
  String _targetLanguage = 'en';
  String _translatedText = '';
  bool _isTranslating = false;
  
  final List<String> _supportedLanguages = ['fr', 'en', 'ar'];

  @override
  void initState() {
    super.initState();
    if (widget.initialText != null) {
      _sourceController.text = widget.initialText!;
    }
  }

  @override
  void dispose() {
    _sourceController.dispose();
    _translationService.dispose();
    super.dispose();
  }

  /// Lancer la traduction
  Future<void> _translate() async {
    final text = _sourceController.text.trim();
    if (text.isEmpty) return;
    
    // Fermer le clavier
    FocusScope.of(context).unfocus();
    
    setState(() {
      _isTranslating = true;
      _translatedText = '';
    });

    try {
      // 1. Vérifier/Télécharger les modèles (feedback utilisateur important ici)
      // Note: Le service gère le téléchargement silencieusement s'il manque, 
      // mais idéalement on affiche une progression pour le premier téléchargement.
      await _translationService.downloadModel(_sourceLanguage);
      await _translationService.downloadModel(_targetLanguage);
      
      // 2. Traduire
      final result = await _translationService.translate(
        text: text,
        sourceLanguage: _sourceLanguage,
        targetLanguage: _targetLanguage,
      );
      
      if (mounted) {
        setState(() {
          _translatedText = result;
        });
        
        // Sauvegarder dans l'historique
        HistoryService().addToHistory(ScanResult(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          content: text,
          translatedContent: result,
          type: ScanType.translation,
          timestamp: DateTime.now(),
          sourceLanguage: _sourceLanguage,
          targetLanguage: _targetLanguage,
        ));
      }
    } catch (e) {
      if (mounted) {
        DialogHelper.showError(context, AppLocalizations.of(context)!.error + ": $e");
      }
    } finally {
      if (mounted) {
        setState(() {
          _isTranslating = false;
        });
      }
    }
  }
  
  /// Échanger les langues
  void _swapLanguages() {
    setState(() {
      final temp = _sourceLanguage;
      _sourceLanguage = _targetLanguage;
      _targetLanguage = temp;
      
      // Si on a déjà un résultat, on le met en source pour retraduire dans l'autre sens
      if (_translatedText.isNotEmpty) {
        _sourceController.text = _translatedText;
        _translatedText = '';
      }
    });
  }

  /// Obtenir le nom de la langue localisé
  String _getLanguageName(String code, AppLocalizations l10n) {
    switch (code) {
      case 'fr': return l10n.french;
      case 'en': return l10n.english;
      case 'ar': return l10n.arabic;
      default: return code;
    }
  }
  
  /// Drapeau correspondant au code pays
  String _getLanguageFlag(String code) {
    switch (code) {
      case 'fr': return "🇫🇷";
      case 'en': return "🇺🇸";
      case 'ar': return "🇸🇦"; // Saoudien (Arabe standard le plus courant en ML Kit ?)
      default: return "🌐";
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: CustomAppBar(
        title: l10n.translation,
        showBackButton: false, // Pas en mode onglet, mais on pourrait le rendre conditionnel
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.paddingMedium),
        child: Column(
          children: [
            // Sélecteur de langues
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildLanguageDropdown(_sourceLanguage, (val) {
                      setState(() => _sourceLanguage = val!);
                    }),
                    IconButton(
                      icon: const Icon(Icons.swap_horiz, color: AppColors.primaryColor),
                      onPressed: _swapLanguages,
                    ),
                    _buildLanguageDropdown(_targetLanguage, (val) {
                      setState(() => _targetLanguage = val!);
                    }),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Zone de texte source
            Container(
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(AppSizes.borderRadius),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                   Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                         Text(l10n.sourceLanguage, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                         const Spacer(),
                         if (_sourceController.text.isNotEmpty)
                           IconButton(
                             icon: const Icon(Icons.clear, size: 20),
                             onPressed: () => _sourceController.clear(),
                             splashRadius: 20,
                           ),
                      ],
                    ),
                  ),
                  TextField(
                    controller: _sourceController,
                    maxLines: 5,
                    minLines: 3,
                    decoration: InputDecoration(
                      hintText: l10n.enterText,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    onChanged: (val) {
                      // Traduction auto optionnelle (pas implémentée pour éviter spam API)
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CustomButton(
                          text: l10n.translate_,
                          width: 120,
                          isLoading: _isTranslating,
                          onPressed: _translate,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Résultat
            if (_translatedText.isNotEmpty)
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppSizes.borderRadius),
                  border: Border.all(color: AppColors.primaryColor.withValues(alpha: 0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            l10n.translationResult, 
                            style: TextStyle(
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.copy, size: 20, color: AppColors.primaryColor),
                            onPressed: () {
                              Clipboard.setData(ClipboardData(text: _translatedText));
                              DialogHelper.showSuccess(context, l10n.copied);
                            },
                            tooltip: l10n.copy,
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        _translatedText,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageDropdown(String currentValue, Function(String?) onChanged) {
    final l10n = AppLocalizations.of(context)!;
    
    return DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: currentValue,
        icon: const Icon(Icons.keyboard_arrow_down, size: 16),
        onChanged: onChanged,
        items: _supportedLanguages.map((String langCode) {
          return DropdownMenuItem<String>(
            value: langCode,
            child: Row(
              children: [
                Text(_getLanguageFlag(langCode)),
                const SizedBox(width: 8),
                Text(
                  _getLanguageName(langCode, l10n).toUpperCase(),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
