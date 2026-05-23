import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:intl/intl.dart';
import '../../data/repositories/vente_repository.dart';

/// Génère et affiche le bon de commande PDF pour une vente validée.
Future<void> genererBonCommandePDF(VenteWithDetails detail) async {
  final pdf = pw.Document();
  final currencyFormat = NumberFormat('#,###', 'fr');
  final dateFormat = DateFormat('dd/MM/yyyy');
  
  // Couleur rouge Canal+
  final canalRed = PdfColor.fromHex('#E4002B');
  final canalBlack = PdfColor.fromHex('#0A0A0A');
  final lightGrey = PdfColor.fromHex('#F8F9FB');

  final vente = detail.vente;
  final client = detail.client;
  final formule = detail.formule;
  final decodeur = detail.decodeur;

  // Numéro de bon
  final numeroBon = 'BC-${DateTime.now().year}-${vente.id.toString().padLeft(4, '0')}';

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(30),
      build: (pw.Context context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            // ── En-tête ──────────────────────────────────────────────
            pw.Container(
              width: double.infinity,
              padding: const pw.EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: pw.BoxDecoration(
                color: canalRed,
                borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
              ),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                    pw.Text('CANAL+', style: pw.TextStyle(
                      color: PdfColors.white, fontSize: 28, fontWeight: pw.FontWeight.bold,
                    )),
                    pw.Text('Manager', style: pw.TextStyle(
                      color: PdfColors.white70, fontSize: 13,
                    )),
                  ]),
                  pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.end, children: [
                    pw.Text('BON DE COMMANDE', style: pw.TextStyle(
                      color: PdfColors.white, fontSize: 14, fontWeight: pw.FontWeight.bold,
                    )),
                    pw.Text(numeroBon, style: pw.TextStyle(
                      color: PdfColors.white, fontSize: 18, fontWeight: pw.FontWeight.bold,
                    )),
                    pw.Text(
                      'Date : ${dateFormat.format(vente.dateVente)}',
                      style: pw.TextStyle(color: PdfColors.white70, fontSize: 11),
                    ),
                  ]),
                ],
              ),
            ),

            pw.SizedBox(height: 20),

            // ── Client & Formule ──────────────────────────────────────
            pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              // Client
              pw.Expanded(
                child: _pdfSection(
                  title: 'CLIENT',
                  canalRed: canalRed,
                  lightGrey: lightGrey,
                  children: [
                    _pdfRow('Nom', '${client.prenom} ${client.nom}'),
                    _pdfRow('Téléphone', client.telephone),
                    if (client.adresse != null) _pdfRow('Adresse', client.adresse!),
                  ],
                ),
              ),
              pw.SizedBox(width: 12),
              // Formule
              pw.Expanded(
                child: _pdfSection(
                  title: 'FORMULE',
                  canalRed: canalRed,
                  lightGrey: lightGrey,
                  children: [
                    _pdfRow('Nom', formule.nom),
                    _pdfRow('Mensualité', '${currencyFormat.format(formule.prixMensuel)} GNF'),
                    if (formule.description != null) _pdfRow('Description', formule.description!),
                  ],
                ),
              ),
            ]),

            pw.SizedBox(height: 12),

            // ── Décodeur ──────────────────────────────────────────────
            _pdfSection(
              title: 'DÉCODEUR ATTRIBUÉ',
              canalRed: canalRed,
              lightGrey: lightGrey,
              children: decodeur != null
                  ? [
                      _pdfRow('Modèle', decodeur.modele),
                      _pdfRow('N° Série', decodeur.numeroSerie),
                      _pdfRow('Statut', 'Neuf'),
                    ]
                  : [_pdfRow('Décodeur', 'Non attribué à cette vente')],
            ),

            pw.SizedBox(height: 12),

            // ── Récapitulatif financier ───────────────────────────────
            _pdfSection(
              title: 'RÉCAPITULATIF FINANCIER',
              canalRed: canalRed,
              lightGrey: lightGrey,
              children: [
                _pdfRow('Frais d\'ouverture', '0 GNF'),
                _pdfRow('Abonnement mensuel', '${currencyFormat.format(formule.prixMensuel)} GNF'),
                pw.Divider(color: PdfColors.grey300),
                _pdfRow('TOTAL PREMIER MOIS', '${currencyFormat.format(formule.prixMensuel)} GNF',
                    bold: true, valueColor: canalRed),
              ],
            ),

            pw.SizedBox(height: 24),

            // ── Signatures ────────────────────────────────────────────
            pw.Row(children: [
              pw.Expanded(
                child: pw.Container(
                  padding: const pw.EdgeInsets.all(12),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.grey300),
                    borderRadius: const pw.BorderRadius.all(pw.Radius.circular(6)),
                  ),
                  child: pw.Column(children: [
                    pw.Text('Signature Agent', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11)),
                    pw.SizedBox(height: 40),
                    pw.Container(height: 1, color: PdfColors.grey300),
                  ]),
                ),
              ),
              pw.SizedBox(width: 20),
              pw.Expanded(
                child: pw.Container(
                  padding: const pw.EdgeInsets.all(12),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.grey300),
                    borderRadius: const pw.BorderRadius.all(pw.Radius.circular(6)),
                  ),
                  child: pw.Column(children: [
                    pw.Text('Signature Client', style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 11)),
                    pw.SizedBox(height: 40),
                    pw.Container(height: 1, color: PdfColors.grey300),
                  ]),
                ),
              ),
            ]),

            pw.Spacer(),

            // ── Footer ────────────────────────────────────────────────
            pw.Divider(color: PdfColors.grey300),
            pw.Center(
              child: pw.Text(
                'Document généré par Canal+ Manager — Confidentiel',
                style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey),
              ),
            ),
          ],
        );
      },
    ),
  );

  await Printing.layoutPdf(onLayout: (_) => pdf.save());
}

// ── Widgets helpers PDF ───────────────────────────────────────────────────────

pw.Widget _pdfSection({
  required String title,
  required PdfColor canalRed,
  required PdfColor lightGrey,
  required List<pw.Widget> children,
}) {
  return pw.Container(
    width: double.infinity,
    padding: const pw.EdgeInsets.all(12),
    decoration: pw.BoxDecoration(
      color: lightGrey,
      borderRadius: const pw.BorderRadius.all(pw.Radius.circular(6)),
      border: pw.Border(left: pw.BorderSide(color: canalRed, width: 3)),
    ),
    child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
      pw.Text(title, style: pw.TextStyle(
        color: canalRed, fontWeight: pw.FontWeight.bold, fontSize: 11,
      )),
      pw.SizedBox(height: 8),
      ...children,
    ]),
  );
}

pw.Widget _pdfRow(String label, String value, {bool bold = false, PdfColor? valueColor}) {
  return pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 4),
    child: pw.Row(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
      pw.SizedBox(
        width: 100,
        child: pw.Text(label, style: const pw.TextStyle(color: PdfColors.grey600, fontSize: 10)),
      ),
      pw.Expanded(
        child: pw.Text(
          value,
          style: pw.TextStyle(
            fontSize: 10,
            fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
            color: valueColor,
          ),
        ),
      ),
    ]),
  );
}
