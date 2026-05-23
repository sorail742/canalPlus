import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';

class RapportsScreen extends ConsumerWidget {
  const RapportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Rapports & Exports'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Ventes'),
              Tab(text: 'Paiements'),
              Tab(text: 'Performances'),
              Tab(text: 'Activité'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _RapportVentesTab(),
            Center(child: Text('Rapport des paiements à venir')),
            Center(child: Text('Rapport de performances à venir')),
            Center(child: Text('Rapport d\'activité à venir')),
          ],
        ),
      ),
    );
  }
}

class _RapportVentesTab extends ConsumerWidget {
  const _RapportVentesTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        // Filtres
        Padding(
          padding: const EdgeInsets.all(AppDimensions.md),
          child: Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: 'ce_mois',
                  decoration: const InputDecoration(
                    labelText: 'Période',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'aujourdhui', child: Text('Aujourd\'hui')),
                    DropdownMenuItem(value: 'cette_semaine', child: Text('Cette semaine')),
                    DropdownMenuItem(value: 'ce_mois', child: Text('Ce mois')),
                    DropdownMenuItem(value: 'ce_trimestre', child: Text('Ce trimestre')),
                  ],
                  onChanged: (val) {},
                ),
              ),
              const SizedBox(width: AppDimensions.md),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: 'tous',
                  decoration: const InputDecoration(
                    labelText: 'Agent',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'tous', child: Text('Tous les agents')),
                  ],
                  onChanged: (val) {},
                ),
              ),
            ],
          ),
        ),

        // Tableau
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: MaterialStateProperty.all(AppColors.surfaceCard),
                columns: const [
                  DataColumn(label: Text('Date')),
                  DataColumn(label: Text('Client')),
                  DataColumn(label: Text('Formule')),
                  DataColumn(label: Text('Décodeur')),
                  DataColumn(label: Text('Statut')),
                  DataColumn(label: Text('Montant', textAlign: TextAlign.right)),
                ],
                rows: const [
                  DataRow(cells: [
                    DataCell(Text('12/05/2024')),
                    DataCell(Text('Diallo Amadou')),
                    DataCell(Text('EVASION')),
                    DataCell(Text('HD - 456789')),
                    DataCell(Text('Validée')),
                    DataCell(Text('150 000 GNF')),
                  ]),
                  DataRow(cells: [
                    DataCell(Text('11/05/2024')),
                    DataCell(Text('Barry Fatoumata')),
                    DataCell(Text('ACCESS')),
                    DataCell(Text('HD - 123456')),
                    DataCell(Text('Validée')),
                    DataCell(Text('50 000 GNF')),
                  ]),
                ],
              ),
            ),
          ),
        ),

        // Actions
        Container(
          padding: const EdgeInsets.all(AppDimensions.md),
          decoration: const BoxDecoration(
            color: AppColors.surface,
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, -2))],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton.icon(
                icon: const Icon(Icons.picture_as_pdf, color: AppColors.canalRed),
                label: const Text('Export PDF', style: TextStyle(color: AppColors.canalRed)),
                onPressed: () {},
                style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.canalRed)),
              ),
              const SizedBox(width: AppDimensions.md),
              ElevatedButton.icon(
                icon: const Icon(Icons.table_chart),
                label: const Text('Export CSV'),
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
