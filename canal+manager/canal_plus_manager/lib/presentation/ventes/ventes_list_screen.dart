import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/status_badge.dart';
import '../../core/widgets/loading_shimmer.dart';
import '../../core/widgets/empty_state_widget.dart';
import '../../core/widgets/app_button.dart';
import 'ventes_providers.dart';

class VentesListScreen extends ConsumerWidget {
  const VentesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ventesAsync = ref.watch(ventesListProvider);
    final currentFilter = ref.watch(ventesFilterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ventes'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppDimensions.md),
            child: AppButton(
              label: 'Nouvelle Vente',
              icon: Icons.add,
              isFullWidth: false,
              onPressed: () {
                // Navigate to new vente wizard
                context.go('/ventes/new');
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search & Filters bar
          Padding(
            padding: const EdgeInsets.all(AppDimensions.md),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Rechercher une vente...',
                      prefixIcon: const Icon(Icons.search, color: AppColors.textTertiary),
                      filled: true,
                      fillColor: AppColors.border.withOpacity(0.3),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
            child: Row(
              children: [
                _FilterChip(
                  label: 'Toutes',
                  isSelected: currentFilter == null,
                  onTap: () => ref.read(ventesFilterProvider.notifier).state = null,
                ),
                _FilterChip(
                  label: 'En attente',
                  isSelected: currentFilter == 'en_attente',
                  onTap: () => ref.read(ventesFilterProvider.notifier).state = 'en_attente',
                ),
                _FilterChip(
                  label: 'Validées',
                  isSelected: currentFilter == 'validee',
                  onTap: () => ref.read(ventesFilterProvider.notifier).state = 'validee',
                ),
                _FilterChip(
                  label: 'Annulées',
                  isSelected: currentFilter == 'annulee',
                  onTap: () => ref.read(ventesFilterProvider.notifier).state = 'annulee',
                ),
              ],
            ),
          ),
          const SizedBox(height: AppDimensions.md),
          // List
          Expanded(
            child: ventesAsync.when(
              loading: () => ListView.builder(
                padding: const EdgeInsets.all(AppDimensions.md),
                itemCount: 5,
                itemBuilder: (_, __) => const Padding(
                  padding: EdgeInsets.only(bottom: AppDimensions.md),
                  child: LoadingShimmer(variant: ShimmerVariant.card),
                ),
              ),
              error: (err, stack) => Center(child: Text('Erreur: $err')),
              data: (ventes) {
                if (ventes.isEmpty) {
                  return EmptyStateWidget(
                    icon: Icons.shopping_cart_outlined,
                    title: 'Aucune vente',
                    subtitle: 'Créez la première !',
                    action: AppButton(
                      label: 'Créer une vente',
                      onPressed: () => context.go('/ventes/new'),
                    ),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(AppDimensions.md),
                  itemCount: ventes.length,
                  itemBuilder: (context, index) {
                    final detail = ventes[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppDimensions.md),
                      child: AppCard(
                        onTap: () => context.go('/ventes/${detail.vente.id}'),
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 22,
                              backgroundColor: AppColors.canalRed.withOpacity(0.1),
                              child: Text(
                                detail.client.nom[0] + detail.client.prenom[0],
                                style: const TextStyle(
                                  color: AppColors.canalRed,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppDimensions.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${detail.client.prenom} ${detail.client.nom}',
                                    style: AppTextStyles.titleLarge,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${detail.formule.nom} • ${detail.decodeur?.numeroSerie ?? 'Sans décodeur'}',
                                    style: AppTextStyles.bodyMedium,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${DateFormat('dd/MM/yyyy HH:mm').format(detail.vente.dateVente)} • Agent: ${detail.agent.nom}',
                                    style: AppTextStyles.bodyMedium.copyWith(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                            _buildStatusBadge(detail.vente.statut),
                          ],
                        ),
                      ),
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

  Widget _buildStatusBadge(String statut) {
    switch (statut) {
      case 'validee':
        return const StatusBadge(
          label: 'Validée',
          backgroundColor: AppColors.successLight,
          textColor: AppColors.success,
        );
      case 'annulee':
        return const StatusBadge(
          label: 'Annulée',
          backgroundColor: AppColors.errorLight,
          textColor: AppColors.error,
        );
      default:
        return const StatusBadge(
          label: 'En attente',
          backgroundColor: AppColors.warningLight,
          textColor: AppColors.warning,
        );
    }
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => onTap(),
        selectedColor: AppColors.canalRed.withOpacity(0.1),
        labelStyle: TextStyle(
          color: isSelected ? AppColors.canalRed : AppColors.textSecondary,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
