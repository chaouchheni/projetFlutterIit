/// Service de génération de PDF à partir d'images
library;

import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:path_provider/path_provider.dart';

class PdfService {
  /// Créer un PDF à partir d'une liste de chemins d'images
  Future<File> createPdfFromImages(List<String> imagePaths) async {
    final pdf = pw.Document();

    for (var path in imagePaths) {
      final image = pw.MemoryImage(
        File(path).readAsBytesSync(),
      );

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Center(
              child: pw.Image(image),
            );
          },
        ),
      );
    }

    // Sauvegarder le fichier temporairement
    final output = await getTemporaryDirectory();
    final file = File('${output.path}/scan_${DateTime.now().millisecondsSinceEpoch}.pdf');
    await file.writeAsBytes(await pdf.save());
    
    return file;
  }
  
  /// Prévisualiser et partager le PDF
  Future<void> previewPdf(File pdfFile) async {
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdfFile.readAsBytes(),
      name: pdfFile.path.split('/').last,
    );
  }
}
