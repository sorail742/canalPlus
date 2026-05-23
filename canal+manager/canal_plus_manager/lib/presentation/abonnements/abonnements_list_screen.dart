import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/status_badge.dart';
import '../../core/widgets/loading_shimmer.dart';
import '../../core/widgets/empty_state_widget.dart';
import '../../data/database/app_database.dart';
import '../auth/auth_provider.dart';

// ── Providers ──────────────────────────────────────────────────────────────

class AbonnementWithDetails {
  final Abonnement abonnement;
  final Client client;
  final Formule formule;
  AbonnementWithDetails({required this.abonnement, required this.client, required this.formule});
}

final abonnementsFilterProvider = StateProvider<String?>((ref) => 'actif');

final abonnementsListProvider = FutureProvider.autoDispose<List<AbonnementWithDetails>>((ref) async {
  final db = ref.watch(databaseProvider);
  final filter = ref.watch(abonnementsFilterProvider);

  final query = db.select(db.abonnements).join([
    innerJoin(db.ventes, db.ventes.id.equalsExp(db.abonnements.venteId)),
    innerJoin(db.clients, db.clients.id.equalsExp(db.ventes.clientId)),
    innerJoin(db.formules, db.formules.id.equalsExp(db.ventes.formuleId)),
  ]);

  if (filter != null) {
    query.where(db.abonnements.statut.equals(filter));
  }

  final rows = await query.get();
  return rows.map((row) => AbonnementWithDetails(
    abonnement: row.readTable(db.abonnements),
    client: row.readTable(db.clients),
    formule: row.readTable(db.formules),
  )).toList();
});

// ── Écran principal ─────────────────────────────────────────────────────────

class AbonnementsListScreen extends ConsumerWidget {
  const AbonnementsListScreen({super.key});

  static const _tabs = [
    _Tab('actif', 'Actifs', AppColors.success),
    _Tab('en_attente', 'En attente', AppColors.warning),
    _Tab('suspendu', 'Suspendus', AppColors.info),
    _Tab('resilie', 'Résiliés', AppColors.error),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentFilter = ref.watch(abonnementsFilterProvider);
    final abonnementsAsync = ref.watch(abonnementsListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Abonnements')),
      body: Column(
        children: [
          // Tabs
          Container(
            color: AppColors.surfaceCard,
            child: Row(
              children: _tabs.map((tab) {
                final isSelected = currentFilter == tab.value;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => ref.read(abonnementsFilterProvider.notifier).state = tab.value,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: isSelected ? AppColors.canalRed : Colors.transparent,
                            width: 3,
                          ),
                        ),
                      ),
                      child: Text(
                        tab.label,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected ? AppColors.canalRed : AppColors.textSecondary,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          // Liste
          Expanded(
            child: abonnementsAsync.when(
              loading: () => ListView.builder(
                padding: const EdgeInsets.all(AppDimensions.md),
                itemCount: 4,
                itemBuilder: (_, __) => const Padding(
                  padding: EdgeInsets.only(bottom: AppDimensions.md),
                  child: LoadingShimmer(variant: ShimmerVariant.card),
                ),
              ),
              error: (e, _) => Center(child: Text('Erreur: $e')),
              data: (abonnements) {
                if (abonnements.isEmpty) {
                  return EmptyStateWidget(
                    icon: Icons.subscriptions_outlined,
                    title: 'Aucun abonnement',
                    subtitle: 'Les abonnements apparaîtront ici après validation des ventes.',
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(AppDimensions.md),
                  itemCount: abonnements.length,
                  itemBuilder: (context, i) {
                    final d = abonnements[i];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppDimensions.md),
                      child: _AbonnementCard(detail: d),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _AbonnementCard extends StatelessWidget {
  final AbonnementWithDetails detail;
  const _AbonnementCard({required this.detail});

  @override
  Widget build(BuildContext context) {
    final a = detail.abonnement;
    final isEnRetard = a.dateFin != null && a.dateFin!.isBefore(DateTime.now()) && a.statut == 'actif';

    return AppCard(
      borderColor: isEnRetard ? AppColors.error.withOpacity(0.5) : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.canalRed.withOpacity(0.1),
                child: Text(
                  '${detail.client.nom[0]}${detail.client.prenom[0]}',
                  style: const TextStyle(color: AppColors.canalRed, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('${detail.client.prenom} ${detail.client.nom}', style: AppTextStyles.titleLarge),
                  Text(detail.formule.nom, style: AppTextStyles.bodyMedium),
                ]),
              ),
              _buildStatusBadge(a.statut),
            ],
          ),
          const Divider(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${NumberFormat('#,###').format(a.montantMensuel)} GNF/mois',
                style: AppTextStyles.titleLarge.copyWith(color: AppColors.canalRed),
              ),
              if (a.dateFin != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isEnRetard ? AppColors.errorLight : AppColors.warningLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    isEnRetard
                        ? 'En retard'
                        : 'Jusqu\'au ${DateFormat('dd/MM/yy').format(a.dateFin!)}',
                    style: TextStyle(
                      fontSize: 11,
                      color: isEnRetard ? AppColors.error : AppColors.warning,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String statut) {
    switch (statut) {
      case 'actif':
        return const StatusBadge(label: '● Actif', backgroundColor: AppColors.successLight, textColor: AppColors.success);
      case 'suspendu':
        return const StatusBadge(label: '⏸ Suspendu', backgroundColor: AppColors.infoLight, textColor: AppColors.info);
      case 'resilie':
        return const StatusBadge(label: '✗ Résilié', backgroundColor: AppColors.errorLight, textColor: AppColors.error);
      default:
        return const StatusBadge(label: '⏳ En attente', backgroundColor: AppColors.warningLight, textColor: AppColors.warning);
    }
  }
}

class _Tab {
  final String value;
  final String label;
  final Color color;
  const _Tab(this.value, this.label, this.color);
}
