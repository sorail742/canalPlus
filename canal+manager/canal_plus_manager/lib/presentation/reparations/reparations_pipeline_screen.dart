import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/status_badge.dart';
import '../../core/widgets/loading_shimmer.dart';
import '../../data/database/app_database.dart';
import '../auth/auth_provider.dart';

// ── Modèles & Providers ────────────────────────────────────────────────────

class ReparationWithDetails {
  final Reparation reparation;
  final Client client;
  final Decodeur decodeur;
  ReparationWithDetails({required this.reparation, required this.client, required this.decodeur});
}

final reparationsProvider = FutureProvider.autoDispose<List<ReparationWithDetails>>((ref) async {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.reparations).join([
    innerJoin(db.clients, db.clients.id.equalsExp(db.reparations.clientId)),
    innerJoin(db.decodeurs, db.decodeurs.id.equalsExp(db.reparations.decodeurId)),
  ]);
  query.orderBy([OrderingTerm.desc(db.reparations.dateReception)]);
  final rows = await query.get();
  return rows.map((row) => ReparationWithDetails(
    reparation: row.readTable(db.reparations),
    client: row.readTable(db.clients),
    decodeur: row.readTable(db.decodeurs),
  )).toList();
});

// ── Colonnes du pipeline ────────────────────────────────────────────────────

const _pipeline = [
  _PipelineCol('recu',           'Reçu',         AppColors.info),
  _PipelineCol('diagnostique',   'Diagnostiqué', AppColors.warning),
  _PipelineCol('attente_pieces', 'Att. Pièces',  AppColors.canalRed),
  _PipelineCol('repare',         'Réparé',       AppColors.success),
  _PipelineCol('restitue',       'Restitué',     AppColors.textSecondary),
  _PipelineCol('irreparable',    'Irréparable',  AppColors.error),
];

// ── Écran Pipeline ──────────────────────────────────────────────────────────

class ReparationsPipelineScreen extends ConsumerWidget {
  const ReparationsPipelineScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repsAsync = ref.watch(reparationsProvider);
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 900;

    return Scaffold(
      appBar: AppBar(title: const Text('Réparations')),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.canalRed,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Nouvelle réparation'),
        onPressed: () {},
      ),
      body: repsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erreur: $e')),
        data: (reparations) {
          if (isDesktop) {
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(AppDimensions.md),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _pipeline.map((col) {
                  final colReps = reparations.where((r) => r.reparation.statut == col.value).toList();
                  return SizedBox(
                    width: 240,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: _PipelineColumn(col: col, reparations: colReps),
                    ),
                  );
                }).toList(),
              ),
            );
          }

          // Mobile : liste avec header d'étape
          return ListView(
            padding: const EdgeInsets.all(AppDimensions.md),
            children: _pipeline.map((col) {
              final colReps = reparations.where((r) => r.reparation.statut == col.value).toList();
              if (colReps.isEmpty) return const SizedBox.shrink();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(children: [
                      Container(width: 8, height: 8, decoration: BoxDecoration(color: col.color, shape: BoxShape.circle)),
                      const SizedBox(width: 8),
                      Text(col.label, style: AppTextStyles.titleLarge.copyWith(color: col.color)),
                      const SizedBox(width: 8),
                      StatusBadge(
                        label: '${colReps.length}',
                        backgroundColor: col.color.withOpacity(0.1),
                        textColor: col.color,
                      ),
                    ]),
                  ),
                  ...colReps.map((r) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _ReparationCard(detail: r),
                  )),
                  const Divider(),
                ],
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

class _PipelineColumn extends StatelessWidget {
  final _PipelineCol col;
  final List<ReparationWithDetails> reparations;
  const _PipelineColumn({required this.col, required this.reparations});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.divider,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: col.color.withOpacity(0.12),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          ),
          child: Row(children: [
            Container(width: 10, height: 10, decoration: BoxDecoration(color: col.color, shape: BoxShape.circle)),
            const SizedBox(width: 8),
            Expanded(child: Text(col.label, style: AppTextStyles.titleLarge.copyWith(color: col.color, fontSize: 13))),
            Text('${reparations.length}', style: TextStyle(color: col.color, fontWeight: FontWeight.bold)),
          ]),
        ),
        SizedBox(
          height: 400,
          child: reparations.isEmpty
              ? Center(child: Text('Aucune', style: AppTextStyles.bodyMedium))
              : ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: reparations.length,
                  itemBuilder: (ctx, i) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _ReparationCard(detail: reparations[i]),
                  ),
                ),
        ),
      ]),
    );
  }
}

class _ReparationCard extends StatelessWidget {
  final ReparationWithDetails detail;
  const _ReparationCard({required this.detail});

  @override
  Widget build(BuildContext context) {
    final r = detail.reparation;
    final jours = DateTime.now().difference(r.dateReception).inDays;
    final isAlertePieces = r.statut == 'attente_pieces' && jours > 10;
    final isGarantie = r.sousGarantie;

    return AppCard(
      borderColor: isAlertePieces ? AppColors.warning : null,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Text('#REP-${r.id.toString().padLeft(3, '0')}',
                style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(width: 8),
            if (isGarantie)
              const StatusBadge(label: '✓ Garantie', backgroundColor: AppColors.successLight, textColor: AppColors.success),
          ]),
          const SizedBox(height: 6),
          Text('${detail.client.prenom} ${detail.client.nom}', style: AppTextStyles.titleLarge.copyWith(fontSize: 13)),
          Text('${detail.decodeur.modele} • N° ${detail.decodeur.numeroSerie}',
              style: AppTextStyles.bodyMedium.copyWith(fontSize: 11)),
          const SizedBox(height: 4),
          Text(
            r.defautConstate.length > 50 ? '${r.defautConstate.substring(0, 50)}…' : r.defautConstate,
            style: AppTextStyles.bodyMedium.copyWith(fontSize: 11),
          ),
          const SizedBox(height: 6),
          Row(children: [
            Text('Reçu il y a $jours j', style: AppTextStyles.bodyMedium.copyWith(fontSize: 11)),
            const Spacer(),
            if (isAlertePieces)
              const Text('⚠️ +10j', style: TextStyle(color: AppColors.warning, fontSize: 11, fontWeight: FontWeight.bold)),
          ]),
        ],
      ),
    );
  }
}

class _PipelineCol {
  final String value;
  final String label;
  final Color color;
  const _PipelineCol(this.value, this.label, this.color);
}
