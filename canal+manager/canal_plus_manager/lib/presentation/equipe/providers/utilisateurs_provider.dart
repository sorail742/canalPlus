import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/database_provider.dart';
import '../../../data/repositories/utilisateur_repository.dart';
import '../../../data/database/app_database.dart';

final utilisateurRepositoryProvider = Provider<UtilisateurRepository>((ref) {
  return UtilisateurRepository(ref.watch(databaseProvider));
});

final utilisateursListProvider = StreamProvider<List<Utilisateur>>((ref) {
  final repository = ref.watch(utilisateurRepositoryProvider);
  return repository.watchAllUtilisateurs();
});
