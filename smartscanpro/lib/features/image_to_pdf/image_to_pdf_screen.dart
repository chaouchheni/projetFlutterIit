/// Écran de conversion d'images en PDF
library;

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/constants.dart';
import '../../core/utils/helpers.dart';
import '../../shared/widgets/custom_app_bar.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/models/scan_result.dart';
import '../history/history_service.dart';
import 'pdf_service.dart';

class ImageToPdfScreen extends StatefulWidget {
  const ImageToPdfScreen({super.key});

  @override
  State<ImageToPdfScreen> createState() => _ImageToPdfScreenState();
}

class _ImageToPdfScreenState extends State<ImageToPdfScreen> {
  final ImagePicker _picker = ImagePicker();
  final PdfService _pdfService = PdfService();
  final List<String> _selectedImages = [];
  bool _isGenerating = false;

  /// Choisir des images depuis la galerie
  Future<void> _pickImages() async {
    try {
      final List<XFile> images = await _picker.pickMultiImage();
      if (images.isNotEmpty) {
        setState(() {
          _selectedImages.addAll(images.map((e) => e.path));
        });
      }
    } catch (e) {
      if (mounted)
        DialogHelper.showError(context, "Erreur lors de la sélection: $e");
    }
  }

  /// Prendre une photo
  Future<void> _takePhoto() async {
    try {
      final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
      if (photo != null) {
        setState(() {
          _selectedImages.add(photo.path);
        });
      }
    } catch (e) {
      if (mounted) DialogHelper.showError(context, "Erreur caméra: $e");
    }
  }

  /// Générer le PDF
  Future<void> _generatePdf() async {
    if (_selectedImages.isEmpty) return;

    setState(() {
      _isGenerating = true;
    });

    try {
      final pdfFile = await _pdfService.createPdfFromImages(_selectedImages);

      // Sauvegarder dans l'historique AVANT le preview (important!)
      HistoryService().addToHistory(
        ScanResult(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          content: "Scan PDF (${_selectedImages.length} images)",
          type: ScanType.pdf,
          timestamp: DateTime.now(),
          filePath: pdfFile.path,
        ),
      );

      if (mounted) {
        DialogHelper.showSuccess(
          context,
          AppLocalizations.of(context)!.pdfCreated,
        );

        // Proposer d'ouvrir/partager (après historique!)
        await _pdfService.previewPdf(pdfFile);
      }
    } catch (e) {
      if (mounted) DialogHelper.showError(context, "Erreur PDF: $e");
    } finally {
      if (mounted) {
        setState(() {
          _isGenerating = false;
        });
      }
    }
  }

  /// Supprimer une image de la sélection
  void _removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CustomAppBar(title: l10n.imageToPdf, showBackButton: false),
      body: Column(
        children: [
          // Liste des images
          Expanded(
            child: _selectedImages.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.photo_library_outlined,
                          size: 64,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.noImagesSelected,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(AppSizes.paddingMedium),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                    itemCount: _selectedImages.length,
                    itemBuilder: (context, index) {
                      return Stack(
                        fit: StackFit.expand,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.file(
                              File(_selectedImages[index]),
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            top: 4,
                            right: 4,
                            child: GestureDetector(
                              onTap: () => _removeImage(index),
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.close,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
          ),

          // Contrôles
          Container(
            padding: const EdgeInsets.all(AppSizes.paddingMedium),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        text: l10n.selectFromGallery,
                        icon: Icons.photo_library,
                        type: CustomButtonType.outline,
                        onPressed: _pickImages,
                      ),
                    ),
                    const SizedBox(width: 12),
                    CustomButton(
                      text: "",
                      icon: Icons.camera_alt,
                      width: 56, // Bouton carré
                      type: CustomButtonType.outline,
                      onPressed: _takePhoto,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                CustomButton(
                  text: l10n.createPdf,
                  icon: Icons.picture_as_pdf,
                  isLoading: _isGenerating,
                  onPressed: _selectedImages.isNotEmpty
                      ? _generatePdf
                      : () {
                          DialogHelper.showError(
                            context,
                            l10n.noImagesSelected,
                          );
                        },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
