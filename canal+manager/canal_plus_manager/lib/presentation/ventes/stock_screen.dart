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

final _stockFilterProvider = StateProvider<String?>((ref) => null);

final stockDecodeursProvider = FutureProvider<List<Decodeur>>((ref) async {
  final db = ref.watch(databaseProvider);
  final filter = ref.watch(_stockFilterProvider);
  final query = db.select(db.decodeurs);
  if (filter != null) {
    query.where((t) => t.statut.equals(filter));
  }
  return query.get();
});

final stockStatsProvider = FutureProvider<Map<String, int>>((ref) async {
  final db = ref.watch(databaseProvider);
  final all = await db.select(db.decodeurs).get();
  return {
    'total': all.length,
    'stock': all.where((d) => d.statut == 'stock').length,
    'vendu': all.where((d) => d.statut == 'vendu').length,
    'sav': all.where((d) => d.statut == 'sav').length,
  };
});

class StockScreen extends ConsumerWidget {
  const StockScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(stockStatsProvider);
    final stockAsync = ref.watch(stockDecodeursProvider);
    final currentFilter = ref.watch(_stockFilterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stock Décodeurs'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppDimensions.md),
            child: AppButton(
              label: 'Ajouter',
              icon: Icons.add,
              isFullWidth: false,
              onPressed: () => _showAddDecodeurDialog(context, ref),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // KPI Cards
          Padding(
            padding: const EdgeInsets.all(AppDimensions.md),
            child: statsAsync.when(
              loading: () => const LoadingShimmer(variant: ShimmerVariant.kpi),
              error: (e, _) => const SizedBox(),
              data: (stats) => Row(children: [
                _KpiCard(label: 'Total', value: stats['total'] ?? 0, color: AppColors.info),
                const SizedBox(width: AppDimensions.sm),
                _KpiCard(label: 'En stock', value: stats['stock'] ?? 0, color: AppColors.success),
                const SizedBox(width: AppDimensions.sm),
                _KpiCard(label: 'Vendus', value: stats['vendu'] ?? 0, color: AppColors.warning),
                const SizedBox(width: AppDimensions.sm),
                _KpiCard(label: 'SAV', value: stats['sav'] ?? 0, color: AppColors.error),
              ]),
            ),
          ),

          // Filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
            child: Row(children: [
              _ChipFilter(label: 'Tous', selected: currentFilter == null,
                  onTap: () => ref.read(_stockFilterProvider.notifier).state = null),
              _ChipFilter(label: 'En stock', selected: currentFilter == 'stock',
                  onTap: () => ref.read(_stockFilterProvider.notifier).state = 'stock'),
              _ChipFilter(label: 'Vendus', selected: currentFilter == 'vendu',
                  onTap: () => ref.read(_stockFilterProvider.notifier).state = 'vendu'),
              _ChipFilter(label: 'SAV', selected: currentFilter == 'sav',
                  onTap: () => ref.read(_stockFilterProvider.notifier).state = 'sav'),
            ]),
          ),
          const SizedBox(height: AppDimensions.md),

          // Liste
          Expanded(
            child: stockAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Erreur: $e')),
              data: (decodeurs) {
                if (decodeurs.isEmpty) {
                  return Center(
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      const Icon(Icons.router_outlined, size: 64, color: AppColors.textTertiary),
                      const SizedBox(height: 16),
                      Text('Aucun décodeur trouvé', style: AppTextStyles.headlineMedium),
                    ]),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(AppDimensions.md),
                  itemCount: decodeurs.length,
                  itemBuilder: (context, index) {
                    final d = decodeurs[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppDimensions.md),
                      child: AppCard(
                        padding: const EdgeInsets.all(16),
                        child: Row(children: [
                          Container(
                            width: 44, height: 44,
                            decoration: BoxDecoration(
                              color: AppColors.infoLight,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.router, color: AppColors.info),
                          ),
                          const SizedBox(width: AppDimensions.md),
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(d.modele, style: AppTextStyles.titleLarge),
                              Text('N° ${d.numeroSerie}', style: AppTextStyles.bodyMedium),
                              Text(
                                DateFormat('dd/MM/yyyy').format(d.createdAt),
                                style: AppTextStyles.bodyMedium.copyWith(fontSize: 12),
                              ),
                            ]),
                          ),
                          _buildDecodeurBadge(d.statut),
                        ]),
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

  Widget _buildDecodeurBadge(String statut) {
    switch (statut) {
      case 'stock': return const StatusBadge(label: 'En stock', backgroundColor: AppColors.successLight, textColor: AppColors.success);
      case 'vendu': return const StatusBadge(label: 'Vendu', backgroundColor: AppColors.warningLight, textColor: AppColors.warning);
      case 'sav': return const StatusBadge(label: 'SAV', backgroundColor: AppColors.infoLight, textColor: AppColors.info);
      case 'hors_service': return const StatusBadge(label: 'Hors service', backgroundColor: AppColors.errorLight, textColor: AppColors.error);
      default: return StatusBadge(label: statut, backgroundColor: AppColors.border, textColor: AppColors.textSecondary);
    }
  }

  void _showAddDecodeurDialog(BuildContext context, WidgetRef ref) {
    final serieCtrl = TextEditingController();
    final modeleCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Ajouter un décodeur'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: modeleCtrl, decoration: const InputDecoration(labelText: 'Modèle')),
          const SizedBox(height: 12),
          TextField(controller: serieCtrl, decoration: const InputDecoration(labelText: 'N° de série')),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
          ElevatedButton(
            onPressed: () async {
              if (serieCtrl.text.isNotEmpty && modeleCtrl.text.isNotEmpty) {
                final db = ref.read(databaseProvider);
                await db.into(db.decodeurs).insert(
                  DecodeursCompanion.insert(numeroSerie: serieCtrl.text, modele: modeleCtrl.text),
                );
                if (context.mounted) {
                  Navigator.pop(context);
                  ref.invalidate(stockDecodeursProvider);
                  ref.invalidate(stockStatsProvider);
                }
              }
            },
            child: const Text('Ajouter'),
          ),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String label;
  final int value;
  final Color color;
  const _KpiCard({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(children: [
          Text('$value', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: color)),
          Text(label, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w500), textAlign: TextAlign.center),
        ]),
      ),
    );
  }
}

class _ChipFilter extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _ChipFilter({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: AppColors.canalRed.withOpacity(0.1),
        labelStyle: TextStyle(
          color: selected ? AppColors.canalRed : AppColors.textSecondary,
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
