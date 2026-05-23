import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_button.dart';
import '../../core/providers/database_provider.dart';
import '../../data/repositories/decodeur_repository.dart';
import '../../domain/models/decodeur.dart';

class DecodeursListScreen extends ConsumerWidget {
  const DecodeursListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final decodeursAsync = ref.watch(decodeursListProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventaire Décodeurs'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: AppColors.canalRed),
            onPressed: () => context.go('/decodeurs/new'),
          ),
        ],
      ),
      body: decodeursAsync.when(
        data: (decodeurs) {
          if (decodeurs.isEmpty) {
            return const Center(child: Text('Aucun décodeur enregistré.'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: decodeurs.length,
            itemBuilder: (context, index) {
              final d = decodeurs[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: const Icon(Icons.router, color: AppColors.canalRed),
                  title: Text('SN: ${d.numeroSerie}', style: AppTextStyles.titleMedium),
                  subtitle: Text('Modèle: ${d.modele}\nStatut: ${d.enStock ? 'En stock' : 'Vendu/Inactif'}', style: AppTextStyles.bodySmall),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.canalRed)),
        error: (e, st) => Center(child: Text('Erreur: $e')),
      ),
    );
  }
}

// Provider for list of decodeurs
final decodeursListProvider = StreamProvider.autoDispose<List<Decodeur>>((ref) {
  final repo = DecodeurRepository(ref.read(databaseProvider));
  return repo.watchAll();
});
