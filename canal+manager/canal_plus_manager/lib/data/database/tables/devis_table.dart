import 'package:drift/drift.dart';
import 'reparations_table.dart';

class Devis extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get reparationId => integer().references(Reparations, #id)();
  RealColumn get montantHt => real()();
  RealColumn get montantTtc => real()();
  TextColumn get lignes => text()(); // JSON : [{description, qte, prixUnit}]
  // statut : 'en_attente' | 'valide' | 'refuse'
  TextColumn get statutValidation => text().withDefault(const Constant('en_attente'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
