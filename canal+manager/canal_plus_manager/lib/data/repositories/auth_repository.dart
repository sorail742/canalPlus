import 'package:drift/drift.dart';
import '../../data/database/app_database.dart';

class AuthRepository {
  final AppDatabase _db;

  AuthRepository(this._db);

  Future<Utilisateur?> login(String username, String passwordHash) async {
    return await (_db.select(_db.utilisateurs)
          ..where((u) =>
              u.username.equals(username) &
              u.password.equals(passwordHash) &
              u.isActive.equals(true)))
        .getSingleOrNull();
  }

  Future<Utilisateur?> getUserById(int id) async {
    return await (_db.select(_db.utilisateurs)..where((u) => u.id.equals(id)))
        .getSingleOrNull();
  }
}
