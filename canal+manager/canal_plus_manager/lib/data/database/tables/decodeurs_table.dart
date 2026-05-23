import 'package:drift/drift.dart';
import 'clients_table.dart';

class Decodeurs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get numeroSerie => text().unique()();
  TextColumn get modele => text()();
  // statut : 'stock' | 'vendu' | 'sav' | 'hors_service'
  TextColumn get statut => text().withDefault(const Constant('stock'))();
  IntColumn get clientId => integer().nullable().references(Clients, #id)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
