import 'package:drift/drift.dart';

class Clients extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nom => text().withLength(min: 1, max: 100)();
  TextColumn get prenom => text().withLength(min: 1, max: 100)();
  TextColumn get telephone => text().withLength(min: 8, max: 20)();
  TextColumn get adresse => text().nullable()();
  TextColumn get cniPath => text().nullable()(); // Chemin local photo CNI
  TextColumn get domicilePath =>
      text().nullable()(); // Justificatif de domicile
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().nullable()();
}
