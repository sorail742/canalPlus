import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/database_provider.dart';
import '../../../data/repositories/client_repository.dart';
import '../../../data/database/app_database.dart';

final clientRepositoryProvider = Provider<ClientRepository>((ref) {
  return ClientRepository(ref.watch(databaseProvider));
});

final clientsListProvider = StreamProvider<List<Client>>((ref) {
  final repository = ref.watch(clientRepositoryProvider);
  return repository.watchAllClients();
});
