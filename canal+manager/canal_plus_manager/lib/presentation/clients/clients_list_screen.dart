import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/status_badge.dart';
import '../../data/database/app_database.dart';

// ── Providers ──────────────────────────────────────────────────────────────

final clientsSearchProvider = StateProvider<String>((ref) => '');
final clientsFilterProvider = StateProvider<String?>((ref) => null); // null=Tous, actif, retard, resilie

class ClientWithStatus {
  final Client client;
  final String? statutAbonnement;
  final DateTime? depuis;
  final String? formuleNom;

  ClientWithStatus({
    required this.client,
    this.statutAbonnement,
    this.depuis,
    this.formuleNom,
  });
}

final clientsListProvider = FutureProvider.autoDispose<List<ClientWithStatus>>((ref) async {
  final db = ref.watch(databaseProvider);
  final search = ref.watch(clientsSearchProvider);
  final filter = ref.watch(clientsFilterProvider);

  // Simplification: On récupère tous les clients
  // Pour un vrai projet, la requête SQL ferait un LEFT JOIN sur abonnements et formules
  final clients = await db.select(db.clients).get();
  
  List<ClientWithStatus> results = [];
  
  for (final c in clients) {
    if (search.isNotEmpty && !c.nom.toLowerCase().contains(search.toLowerCase()) && !c.prenom.toLowerCase().contains(search.toLowerCase()) && !c.telephone.contains(search)) {
      continue;
    }
    
    // Simuler le statut pour l'instant
    results.add(ClientWithStatus(
      client: c,
      statutAbonnement: 'actif',
      depuis: c.createdAt,
      formuleNom: 'ACCESS',
    ));
  }

  if (filter != null) {
    results = results.where((c) => c.statutAbonnement == filter).toList();
  }

  return results;
});

// ── Écran Liste Clients ──────────────────────────────────────────────────────

class ClientsListScreen extends ConsumerWidget {
  const ClientsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clientsAsync = ref.watch(clientsListProvider);
    final filter = ref.watch(clientsFilterProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Clients')),
      body: Column(
        children: [
          // Recherche & Filtres
          Padding(
            padding: const EdgeInsets.all(AppDimensions.md),
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Rechercher par nom, téléphone...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: AppColors.surfaceCard,
                  ),
                  onChanged: (value) => ref.read(clientsSearchProvider.notifier).state = value,
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChip(label: 'Tous', value: null, current: filter),
                      const SizedBox(width: 8),
                      _FilterChip(label: 'Actifs', value: 'actif', current: filter),
                      const SizedBox(width: 8),
                      _FilterChip(label: 'En retard', value: 'retard', current: filter),
                      const SizedBox(width: 8),
                      _FilterChip(label: 'Résiliés', value: 'resilie', current: filter),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Liste
          Expanded(
            child: clientsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Erreur: $e')),
              data: (clients) {
                if (clients.isEmpty) {
                  return const Center(child: Text('Aucun client trouvé.'));
                }
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
                  itemCount: clients.length,
                  itemBuilder: (context, i) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _ClientCard(data: clients[i]),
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

class _FilterChip extends ConsumerWidget {
  final String label;
  final String? value;
  final String? current;

  const _FilterChip({required this.label, required this.value, required this.current});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSelected = value == current;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      selectedColor: AppColors.canalRed.withOpacity(0.2),
      labelStyle: TextStyle(
        color: isSelected ? AppColors.canalRed : AppColors.textSecondary,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      onSelected: (selected) {
        if (selected) ref.read(clientsFilterProvider.notifier).state = value;
      },
    );
  }
}

class _ClientCard extends StatelessWidget {
  final ClientWithStatus data;
  const _ClientCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final c = data.client;
    final initials = '${c.nom.isNotEmpty ? c.nom[0] : ''}${c.prenom.isNotEmpty ? c.prenom[0] : ''}'.toUpperCase();

    return AppCard(
      child: InkWell(
        onTap: () {}, // Navigate to detail
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.canalRed.withOpacity(0.1),
              child: Text(
                initials,
                style: const TextStyle(color: AppColors.canalRed, fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${c.prenom} ${c.nom}',
                          style: AppTextStyles.titleLarge.copyWith(fontSize: 16),
                        ),
                      ),
                      if (data.statutAbonnement == 'actif')
                        const StatusBadge(label: 'Actif', backgroundColor: AppColors.successLight, textColor: AppColors.success)
                      else if (data.statutAbonnement == 'retard')
                        const StatusBadge(label: 'Retard', backgroundColor: AppColors.warningLight, textColor: AppColors.warning)
                      else
                        const StatusBadge(label: 'Inactif', backgroundColor: AppColors.textTertiary, textColor: Colors.white),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.phone, size: 14, color: AppColors.textTertiary),
                      const SizedBox(width: 4),
                      Text(c.telephone, style: AppTextStyles.bodyMedium),
                      const SizedBox(width: 12),
                      if (c.adresse != null) ...[
                        const Icon(Icons.location_on, size: 14, color: AppColors.textTertiary),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            c.adresse!,
                            style: AppTextStyles.bodyMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (data.formuleNom != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Abonnement: ${data.formuleNom} • depuis ${DateFormat('dd/MM/yyyy').format(data.depuis!)}',
                      style: AppTextStyles.bodyMedium.copyWith(fontSize: 12, color: AppColors.textTertiary),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
