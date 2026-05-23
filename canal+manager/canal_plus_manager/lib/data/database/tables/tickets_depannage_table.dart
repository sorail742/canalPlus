import 'package:drift/drift.dart';
import 'clients_table.dart';
import 'utilisateurs_table.dart';

class TicketsDepannage extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get clientId => integer().references(Clients, #id)();
  IntColumn get assigneA => integer().nullable().references(Utilisateurs, #id)();
  // categorie : 'ecran_noir' | 'pas_de_son' | 'acces_refuse' | 'telecommande' | 'internet' | 'autre'
  TextColumn get categorie => text()();
  TextColumn get description => text()();
  TextColumn get codeErreur => text().nullable()();
  // statut : 'ouvert' | 'en_cours' | 'escalade' | 'resolu' | 'ferme'
  TextColumn get statut => text().withDefault(const Constant('ouvert'))();
  TextColumn get etapesResolution => text().nullable()(); // JSON array d'étapes
  DateTimeColumn get dateEscalade => dateTime().nullable()();
  DateTimeColumn get dateResolution => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
