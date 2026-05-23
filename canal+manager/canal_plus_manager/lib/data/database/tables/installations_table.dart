import 'package:drift/drift.dart';
import 'ventes_table.dart';
import 'utilisateurs_table.dart';

class Installations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get venteId => integer().references(Ventes, #id)();
  IntColumn get technicienId => integer().references(Utilisateurs, #id)();
  DateTimeColumn get datePrevue => dateTime()();
  DateTimeColumn get dateReelle => dateTime().nullable()();
  RealColumn get signalPct => real().nullable()();
  RealColumn get azimut => real().nullable()();
  RealColumn get elevation => real().nullable()();
  RealColumn get longueurCable => real().nullable()();
  TextColumn get photosPaths => text().nullable()(); // JSON array de chemins
  TextColumn get rapportPath => text().nullable()();
  BoolColumn get checklistComplete =>
      boolean().withDefault(const Constant(false))();
  // statut : 'planifie' | 'en_cours' | 'termine' | 'eche'
  TextColumn get statut => text().withDefault(const Constant('planifie'))();
  TextColumn get signatureClientPath => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
