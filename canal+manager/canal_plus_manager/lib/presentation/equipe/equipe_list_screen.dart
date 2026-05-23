import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import 'providers/utilisateurs_provider.dart';

class EquipeListScreen extends ConsumerWidget {
  const EquipeListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final equipeAsync = ref.watch(utilisateursListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion de l\'Équipe'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/equipe/new'),
        label: const Text('Nouvel Utilisateur'),
        icon: const Icon(Icons.person_add),
        backgroundColor: AppColors.canalRed,
      ),
      body: equipeAsync.when(
        data: (equipe) {
          if (equipe.isEmpty) {
            return const Center(child: Text('Aucun utilisateur enregistré.'));
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(color: Colors.black.withAlpha(10), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('ID')),
                    DataColumn(label: Text('Prénom & Nom')),
                    DataColumn(label: Text('Identifiant (Login)')),
                    DataColumn(label: Text('Rôle')),
                    DataColumn(label: Text('Statut')),
                  ],
                  rows: equipe.map((user) {
                    return DataRow(
                      cells: [
                        DataCell(Text('#${user.id}')),
                        DataCell(Text('${user.prenom} ${user.nom}')),
                        DataCell(Text(user.username)),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.blue.withAlpha(30),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(user.role.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.blue)),
                          )
                        ),
                        DataCell(
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(user.isActive ? Icons.check_circle : Icons.cancel, color: user.isActive ? Colors.green : Colors.red, size: 16),
                              const SizedBox(width: 4),
                              Text(user.isActive ? 'Actif' : 'Inactif'),
                            ],
                          )
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Erreur: $e')),
      ),
    );
  }
}
