import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/database_provider.dart';
import '../../../data/repositories/abonnement_repository.dart';

final abonnementRepositoryProvider = Provider<AbonnementRepository>((ref) {
  return AbonnementRepository(ref.watch(databaseProvider));
});

final abonnementFilterProvider = StateProvider<AbonnementFilter>((ref) {
  return AbonnementFilter(statut: 'actif'); // Par défaut on affiche les actifs
});

final abonnementsListProvider = StreamProvider<List<AbonnementWithDetails>>((ref) {
  final filter = ref.watch(abonnementFilterProvider);
  final repository = ref.watch(abonnementRepositoryProvider);
  return repository.watchAll(filter: filter);
});

final abonnementDetailProvider = FutureProvider.family<AbonnementWithDetails?, int>((ref, id) async {
  final repository = ref.watch(abonnementRepositoryProvider);
  return repository.getById(id);
});

final financialStatsProvider = FutureProvider.family<FinancialStats, DateTime>((ref, mois) async {
  final repository = ref.watch(abonnementRepositoryProvider);
  return repository.getFinancialStats(mois);
});
