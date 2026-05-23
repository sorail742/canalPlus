import 'package:drift/drift.dart';
import '../../data/database/app_database.dart';
import '../../domain/models/decodeur.dart' as domain;

class DecodeurRepository {
  final AppDatabase database;
  DecodeurRepository(this.database);

  Stream<List<domain.Decodeur>> watchAll() => database.select(database.decodeurs).watch().map((rows) => rows.map((row) => domain.Decodeur(id: row.id, numeroSerie: row.numeroSerie, modele: row.modele, enStock: row.statut == 'stock')).toList());

  // Returns a future list of all decoders (used for lookups)
  Future<List<domain.Decodeur>> getAllDecodeurs() async => (await database.select(database.decodeurs).get()).map((row) => domain.Decodeur(id: row.id, numeroSerie: row.numeroSerie, modele: row.modele, enStock: row.statut == 'stock')).toList();

  Future<int> insertDecodeur(DecodeursCompanion decodeur) async {
    return await database.into(database.decodeurs).insert(decodeur);
  }

  Future<int> deleteDecodeur(int id) async {
    return await (database.delete(database.decodeurs)..where((d) => d.id.equals(id))).go();
  }

  Future<List<domain.Decodeur>> getAvailableStock() async {
    return await (database.select(database.decodeurs)..where((d) => d.statut.equals('stock'))).get().then((rows) => rows.map((row) => domain.Decodeur(id: row.id, numeroSerie: row.numeroSerie, modele: row.modele, enStock: row.statut == 'stock')).toList());
  }
}
