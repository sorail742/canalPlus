import 'package:drift/drift.dart';

class Utilisateurs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nom => text().withLength(min: 1, max: 100)();
  TextColumn get prenom => text().withLength(min: 1, max: 100)();
  TextColumn get username => text().withLength(min: 3, max: 50).unique()();
  TextColumn get password => text()(); // Stockage du mot de passe haché
  TextColumn get role =>
      text().withDefault(const Constant('agent'))(); // 'admin' ou 'agent'
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
