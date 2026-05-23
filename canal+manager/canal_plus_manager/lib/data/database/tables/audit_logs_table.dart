import 'package:drift/drift.dart';
import 'utilisateurs_table.dart';

class AuditLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get utilisateurId => integer().nullable().references(Utilisateurs, #id)();
  TextColumn get action => text()();       // 'CREATE' | 'UPDATE' | 'DELETE' | 'LOGIN'
  TextColumn get entite => text()();       // 'client' | 'vente' | etc.
  IntColumn get entiteId => integer().nullable()();
  TextColumn get details => text().nullable()(); // JSON des changements
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
