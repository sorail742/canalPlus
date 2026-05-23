import 'package:drift/drift.dart';
import 'ventes_table.dart';

class Abonnements extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get venteId => integer().references(Ventes, #id)();
  DateTimeColumn get dateDebut => dateTime()();
  DateTimeColumn get dateFin => dateTime().nullable()();
  RealColumn get montantMensuel => real()();
  // statut : 'actif' | 'suspendu' | 'resilie' | 'en_attente'
  TextColumn get statut => text().withDefault(const Constant('en_attente'))();
  TextColumn get modeReglement => text().nullable()(); // 'cash' | 'mobile_money' | 'virement'
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
