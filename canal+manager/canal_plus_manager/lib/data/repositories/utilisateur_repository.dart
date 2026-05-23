import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import '../database/app_database.dart';

class UtilisateurRepository {
  final AppDatabase _db;

  UtilisateurRepository(this._db);

  static String hashPassword(String password) {
    final bytes = utf8.encode(password);
    return sha256.convert(bytes).toString();
  }

  Future<Utilisateur?> login(String username, String password) async {
    final hashedPassword = hashPassword(password);
    return await (_db.select(_db.utilisateurs)
          ..where((u) =>
              u.username.equals(username) &
              u.password.equals(hashedPassword) &
              u.isActive.equals(true)))
        .getSingleOrNull();
  }

  // Méthode pour insérer un nouvel utilisateur (avec hachage du mot de passe)
  Future<void> insertUtilisateur(String nom, String prenom, String username,
      String password, String role) async {
    final hashedPassword = hashPassword(password);
    await _db.into(_db.utilisateurs).insert(
          UtilisateursCompanion.insert(
            nom: nom,
            prenom: prenom,
            username: username,
            password: hashedPassword,
            role: Value(role),
          ),
        );
  }

  Future<void> ensureAdminUser() async {
    final admin = await (_db.select(_db.utilisateurs)
          ..where((u) => u.username.equals('admin')))
        .getSingleOrNull();

    if (admin == null) {
      await _db.into(_db.utilisateurs).insert(
            UtilisateursCompanion.insert(
              nom: 'Admin',
              prenom: 'System',
              username: 'admin',
              password: hashPassword('Admin@2026'),
              role: const Value('admin'),
            ),
          );
    }
  }

  // Méthode pour observer tous les utilisateurs (pour le provider)
  Stream<List<Utilisateur>> watchAllUtilisateurs() {
    return _db.select(_db.utilisateurs).watch();
  }
}
