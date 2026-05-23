import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/vente_repository.dart';
import '../auth/auth_provider.dart';

final venteRepositoryProvider = Provider<IVenteRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return VenteRepository(db);
});

// Filtre pour la liste des ventes
final ventesFilterProvider = StateProvider<String?>((ref) => null);

// Provider principal des ventes qui écoute le filtre et le stream de la DB
final ventesListProvider = StreamProvider<List<VenteWithDetails>>((ref) {
  final filter = ref.watch(ventesFilterProvider);
  final repo = ref.watch(venteRepositoryProvider);
  return repo.watchAll(statut: filter);
});

// Provider pour les détails d'une vente spécifique
final venteDetailProvider = FutureProvider.family<VenteWithDetails?, int>((ref, id) {
  final repo = ref.watch(venteRepositoryProvider);
  return repo.getById(id);
});

// Controller pour les actions sur les ventes
final ventesActionControllerProvider = Provider<VentesActionController>((ref) {
  return VentesActionController(ref);
});

class VentesActionController {
  final ProviderRef _ref;

  VentesActionController(this._ref);

  Future<void> valider(int venteId) async {
    // Dans une vraie app, récupérer l'ID de l'agent connecté
    // via le state auth, ici on mock avec l'ID 1
    final repo = _ref.read(venteRepositoryProvider);
    await repo.valider(venteId, 1);
  }

  Future<void> annuler(int venteId, String motif) async {
    final repo = _ref.read(venteRepositoryProvider);
    await repo.annuler(venteId, motif, 1);
  }
}
