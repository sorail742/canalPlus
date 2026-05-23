import 'package:drift/drift.dart';
import 'clients_table.dart';
import 'formules_table.dart';
import 'decodeurs_table.dart';
import 'utilisateurs_table.dart';

class Ventes extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get clientId => integer().references(Clients, #id)();
  IntColumn get formuleId => integer().references(Formules, #id)();
  IntColumn get decodeurId => integer().nullable().references(Decodeurs, #id)();
  IntColumn get agentId => integer().references(Utilisateurs, #id)();
  // statut : 'en_attente' | 'validee' | 'annulee'
  TextColumn get statut => text().withDefault(const Constant('en_attente'))();
  TextColumn get motifAnnulation => text().nullable()();
  DateTimeColumn get dateVente => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get dateValidation => dateTime().nullable()();
}
