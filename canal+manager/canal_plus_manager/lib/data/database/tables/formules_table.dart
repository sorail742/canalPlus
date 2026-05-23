import 'package:drift/drift.dart';

class Formules extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nom => text()();
  RealColumn get prixMensuel => real()();
  TextColumn get description => text().nullable()();
  BoolColumn get actif => boolean().withDefault(const Constant(true))();
  TextColumn get canaux =>
      text().nullable()(); // JSON list des chaînes incluses
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
