import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:intl/intl.dart';

import '../../data/repositories/abonnement_repository.dart';

class CourrierResiliationPdf {
  static Future<void> generateAndPreview(AbonnementWithDetails details, String motif) async {
    final pdf = pw.Document();

    final client = details.client;
    final abo = details.abonnement;
    final dateDuJour = DateFormat('dd/MM/yyyy').format(DateTime.now());

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text('CANAL+ MANAGER', style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold, color: const PdfColor.fromInt(0xFFE4002B))),
                      pw.Text('Agence Principale'),
                      pw.Text('BP 1234, Conakry'),
                      pw.Text('contact@canalplus.gn'),
                    ],
                  ),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.end,
                    children: [
                      pw.Text('À l\'attention de :'),
                      pw.Text('${client.prenom} ${client.nom}', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.Text(client.adresse ?? 'Adresse non renseignée'),
                      pw.Text(client.telephone),
                    ],
                  ),
                ],
              ),
              pw.SizedBox(height: 50),

              // Lieu et Date
              pw.Align(
                alignment: pw.Alignment.centerRight,
                child: pw.Text('Fait à Conakry, le $dateDuJour'),
              ),
              pw.SizedBox(height: 30),

              // Objet
              pw.Text(
                'Objet : Confirmation de résiliation de votre abonnement Canal+',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 14),
              ),
              pw.Text('Référence Abonnement : ABO-${abo.id.toString().padLeft(6, '0')}'),
              pw.SizedBox(height: 30),

              // Corps
              pw.Text('Madame, Monsieur ${client.nom},'),
              pw.SizedBox(height: 15),
              pw.Text(
                'Nous vous confirmons la prise en compte de votre demande de résiliation pour l\'abonnement référencé ci-dessus, souscrit initialement le ${DateFormat('dd/MM/yyyy').format(abo.dateDebut)}.',
              ),
              pw.SizedBox(height: 10),
              pw.Text(
                'Conformément à nos échanges, la résiliation prend effet immédiatement. Le motif enregistré pour cette résiliation est le suivant : $motif.',
              ),
              pw.SizedBox(height: 10),
              pw.Text(
                'Sachez que vous devez restituer le matériel (Décodeur) s\'il s\'agit d\'un matériel en location, ou vous en restez propriétaire le cas échéant. Tout impayé antérieur à cette date reste dû.',
              ),
              pw.SizedBox(height: 15),
              pw.Text(
                'Nous regrettons votre départ et espérons vous revoir très prochainement parmi nos abonnés.',
              ),
              pw.SizedBox(height: 30),
              pw.Text('Veuillez agréer, Madame, Monsieur, l\'expression de nos salutations distinguées.'),
              pw.SizedBox(height: 50),

              // Signatures
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text('Le Service Client\n\n_________________'),
                  pw.Text('Signature du Client\n(Pour accord)\n\n_________________'),
                ],
              ),
              
              pw.Spacer(),
              // Footer
              pw.Center(
                child: pw.Text(
                  'Ce document est généré informatiquement et vaut accusé de réception.',
                  style: const pw.TextStyle(color: PdfColors.grey, fontSize: 10),
                ),
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
      name: 'Resiliation_ABO-${abo.id.toString().padLeft(6, '0')}.pdf',
    );
  }
}
