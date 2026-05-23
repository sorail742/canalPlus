import 'package:drift/drift.dart';
import 'decodeurs_table.dart';
import 'clients_table.dart';

class Reparations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get decodeurId => integer().references(Decodeurs, #id)();
  IntColumn get clientId => integer().references(Clients, #id)();
  TextColumn get defautConstate => text()();
  BoolColumn get sousGarantie => boolean()();
  // statut : 'recu' | 'diagnostique' | 'attente_pieces' | 'repare' | 'restitue' | 'irreparable'
  TextColumn get statut => text().withDefault(const Constant('recu'))();
  TextColumn get notesInterne => text().nullable()();
  TextColumn get bordereauPath => text().nullable()();
  DateTimeColumn get dateReception => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get dateRestitution => dateTime().nullable()();
}
