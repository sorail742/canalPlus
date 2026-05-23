import 'package:drift/drift.dart';
import '../database/app_database.dart';

class ClientRepository {
  final AppDatabase db;

  ClientRepository(this.db);

  Stream<List<Client>> watchAllClients() {
    return db.select(db.clients).watch();
  }

  Future<Client> getClientById(int id) async {
    return await (db.select(db.clients)..where((c) => c.id.equals(id))).getSingle();
  }

  Future<int> insertClient(ClientsCompanion client) async {
    return await db.into(db.clients).insert(client);
  }

  Future<bool> updateClient(Client client) async {
    return await db.update(db.clients).replace(client);
  }

  Future<int> deleteClient(int id) async {
    return await (db.delete(db.clients)..where((c) => c.id.equals(id))).go();
  }
}
