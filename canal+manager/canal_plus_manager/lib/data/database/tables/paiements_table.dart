import 'package:drift/drift.dart';
import 'abonnements_table.dart';
import 'utilisateurs_table.dart';

class Paiements extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get abonnementId => integer().references(Abonnements, #id)();
  RealColumn get montant => real()();
  DateTimeColumn get datePaiement => dateTime()();
  TextColumn get mode => text()(); // 'cash' | 'mobile_money' | 'virement' | 'cheque'
  TextColumn get reference => text().nullable()();
  IntColumn get agentId => integer().references(Utilisateurs, #id)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
