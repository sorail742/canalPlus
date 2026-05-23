import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/database_provider.dart';
import '../../../data/repositories/vente_repository.dart';

final venteRepositoryProvider = Provider<VenteRepository>((ref) {
  return VenteRepository(ref.watch(databaseProvider));
});

final ventesListProvider = StreamProvider<List<VenteWithDetails>>((ref) {
  final repository = ref.watch(venteRepositoryProvider);
  return repository.watchAll();
});
