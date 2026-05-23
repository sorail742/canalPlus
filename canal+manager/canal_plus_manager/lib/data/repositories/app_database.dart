import 'package:drift/drift.dart';
import 'connection/connection.dart' as connection;

import 'tables/clients_table.dart';
import 'tables/decodeurs_table.dart';
import 'tables/formules_table.dart';
import 'tables/ventes_table.dart';
import 'tables/abonnements_table.dart';
import 'tables/paiements_table.dart';
import 'tables/installations_table.dart';
import 'tables/tickets_depannage_table.dart';
import 'tables/reparations_table.dart';
import 'tables/devis_table.dart';
import 'tables/utilisateurs_table.dart';
import 'tables/audit_logs_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Clients,
  Decodeurs,
  Formules,
  Ventes,
  Abonnements,
  Paiements,
  Installations,
  TicketsDepannage,
  Reparations,
  Devis,
  Utilisateurs,
  AuditLogs,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(connection.openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();

        await into(utilisateurs).insert(
          UtilisateursCompanion.insert(
            nom: 'Admin',
            prenom: 'System',
            username: 'admin',
            password:
                'f50937a094255160b73010b98544d6731e84a275b2826a74950a41703c72b839',
            role: const Value('admin'),
          ),
        );

        await into(formules).insert(
          FormulesCompanion.insert(
            nom: 'Evasion',
            prixMensuel: 10000.0,
            description: const Value('Bouquet complet'),
            canaux: const Value('["Canal+ Sport", "Canal+ Cinema", "Novelas"]'),
          ),
        );
      },
    );
  }
}
