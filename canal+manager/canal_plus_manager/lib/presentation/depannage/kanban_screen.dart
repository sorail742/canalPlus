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

// ── Modèle ─────────────────────────────────────────────────────────────────

class TicketWithDetails {
  final TicketDepannage ticket;
  final Client client;
  final Utilisateur? agent;
  TicketWithDetails({required this.ticket, required this.client, this.agent});
}

// ── Providers ──────────────────────────────────────────────────────────────

final ticketsProvider = FutureProvider.autoDispose<List<TicketWithDetails>>((ref) async {
  final db = ref.watch(databaseProvider);
  final query = db.select(db.ticketsDepannage).join([
    innerJoin(db.clients, db.clients.id.equalsExp(db.ticketsDepannage.clientId)),
    leftOuterJoin(db.utilisateurs, db.utilisateurs.id.equalsExp(db.ticketsDepannage.assigneA)),
  ]);
  query.orderBy([OrderingTerm.desc(db.ticketsDepannage.createdAt)]);
  final rows = await query.get();
  return rows.map((row) => TicketWithDetails(
    ticket: row.readTable(db.ticketsDepannage),
    client: row.readTable(db.clients),
    agent: row.readTableOrNull(db.utilisateurs),
  )).toList();
});

const _colonnes = [
  _KanbanCol('ouvert',   'Ouvert',   AppColors.error),
  _KanbanCol('en_cours', 'En cours', AppColors.warning),
  _KanbanCol('escalade', 'Escaladé', AppColors.canalRed),
  _KanbanCol('resolu',   'Résolu',   AppColors.success),
];

// ── Écran Kanban ─────────────────────────────────────────────────────────────

class KanbanScreen extends ConsumerWidget {
  const KanbanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ticketsAsync = ref.watch(ticketsProvider);
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 900;

    return Scaffold(
      appBar: AppBar(title: const Text('Dépannage SAV')),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.canalRed,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Nouveau ticket'),
        onPressed: () {},
      ),
      body: ticketsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erreur: $e')),
        data: (tickets) {
          if (isDesktop) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _colonnes.map((col) {
                final colTickets = tickets.where((t) => t.ticket.statut == col.value).toList();
                return Expanded(child: _KanbanColumn(col: col, tickets: colTickets));
              }).toList(),
            );
          }
          // Mobile : onglets
          return DefaultTabController(
            length: _colonnes.length,
            child: Column(
              children: [
                TabBar(
                  isScrollable: true,
                  tabs: _colonnes.map((col) {
                    final count = tickets.where((t) => t.ticket.statut == col.value).length;
                    return Tab(child: Row(children: [
                      Text(col.label),
                      if (count > 0) ...[
                        const SizedBox(width: 6),
                        Container(
                          width: 20, height: 20,
                          decoration: BoxDecoration(color: col.color, shape: BoxShape.circle),
                          child: Center(child: Text('$count', style: const TextStyle(color: Colors.white, fontSize: 10))),
                        ),
                      ],
                    ]));
                  }).toList(),
                ),
                Expanded(
                  child: TabBarView(
                    children: _colonnes.map((col) {
                      final colTickets = tickets.where((t) => t.ticket.statut == col.value).toList();
                      return _KanbanColumn(col: col, tickets: colTickets, compact: true);
                    }).toList(),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _KanbanColumn extends StatelessWidget {
  final _KanbanCol col;
  final List<TicketWithDetails> tickets;
  final bool compact;
  const _KanbanColumn({required this.col, required this.tickets, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(compact ? 0 : 8),
      decoration: BoxDecoration(
        color: AppColors.divider,
        borderRadius: BorderRadius.circular(compact ? 0 : 16),
      ),
      child: Column(
        children: [
          // En-tête colonne
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: col.color.withOpacity(0.15),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(compact ? 0 : 16),
                topRight: Radius.circular(compact ? 0 : 16),
              ),
            ),
            child: Row(children: [
              Container(
                width: 10, height: 10,
                decoration: BoxDecoration(color: col.color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 8),
              Text(col.label, style: AppTextStyles.titleLarge.copyWith(color: col.color)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: col.color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('${tickets.length}', style: TextStyle(color: col.color, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ]),
          ),
          // Tickets
          Expanded(
            child: tickets.isEmpty
                ? Center(child: Text('Aucun ticket', style: AppTextStyles.bodyMedium))
                : ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: tickets.length,
                    itemBuilder: (context, i) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _TicketCard(detail: tickets[i]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _TicketCard extends StatelessWidget {
  final TicketWithDetails detail;
  const _TicketCard({required this.detail});

  static const _categorieIcons = {
    'ecran_noir': Icons.tv_off,
    'pas_de_son': Icons.volume_off,
    'acces_refuse': Icons.lock,
    'telecommande': Icons.settings_remote,
    'internet': Icons.wifi_off,
    'autre': Icons.help_outline,
  };

  @override
  Widget build(BuildContext context) {
    final t = detail.ticket;
    final age = DateTime.now().difference(t.createdAt);
    final isEscaladeAuto = age.inHours >= 48 && t.statut != 'resolu' && t.statut != 'ferme';

    return AppCard(
      borderColor: isEscaladeAuto ? AppColors.warning : null,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Text('#${t.id}', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                t.categorie.replaceAll('_', ' ').toUpperCase(),
                style: AppTextStyles.titleLarge.copyWith(fontSize: 13),
              ),
            ),
            Text(
              _formatAge(age),
              style: AppTextStyles.bodyMedium.copyWith(fontSize: 11, color: isEscaladeAuto ? AppColors.warning : null),
            ),
          ]),
          const SizedBox(height: 6),
          Row(children: [
            Icon(_categorieIcons[t.categorie] ?? Icons.help_outline, size: 16, color: AppColors.textTertiary),
            const SizedBox(width: 6),
            Expanded(child: Text('${detail.client.prenom} ${detail.client.nom}', style: AppTextStyles.bodyMedium)),
          ]),
          if (isEscaladeAuto) ...[
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: AppColors.warningLight, borderRadius: BorderRadius.circular(6)),
              child: const Text('⚠️ Escalade requise (>48h)', style: TextStyle(color: AppColors.warning, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
          ],
          if (detail.agent != null) ...[
            const SizedBox(height: 6),
            Text('Assigné: ${detail.agent!.prenom} ${detail.agent!.nom}',
                style: AppTextStyles.bodyMedium.copyWith(fontSize: 11)),
          ],
        ],
      ),
    );
  }

  String _formatAge(Duration d) {
    if (d.inMinutes < 60) return 'Il y a ${d.inMinutes}min';
    if (d.inHours < 24) return 'Il y a ${d.inHours}h';
    return 'Il y a ${d.inDays}j';
  }
}

class _KanbanCol {
  final String value;
  final String label;
  final Color color;
  const _KanbanCol(this.value, this.label, this.color);
}
