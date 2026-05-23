import 'package:drift/drift.dart';
import 'dart:io';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

import 'tables/clients_table.dart';
import 'tables/decodeurs_table.dart';
import 'tables/ventes_table.dart';
import 'tables/abonnements_table.dart';
import 'tables/paiements_table.dart';
import 'tables/installations_table.dart';
import 'tables/tickets_depannage_table.dart';
import 'tables/reparations_table.dart';
import 'tables/formules_table.dart';
import 'tables/utilisateurs_table.dart';
import 'tables/audit_logs_table.dart';
import 'tables/devis_table.dart';

part 'app_database.g.dart';

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'canal_plus_manager.sqlite'));

    if (Platform.isAndroid) {
      await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();
    }

    final cachebase = (await getTemporaryDirectory()).path;
    sqlite3.tempDirectory = cachebase;

    return NativeDatabase.createInBackground(file);
  });
}

@DriftDatabase(tables: [
  Clients, Decodeurs, Formules, Ventes, Abonnements, Paiements, 
  Installations, TicketsDepannage, Reparations, Devis, Utilisateurs, AuditLogs
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
        
        // Hash for default admin
        final bytes = utf8.encode('Admin@2025');
        final digest = sha256.convert(bytes);
        final defaultHash = digest.toString();

        await into(utilisateurs).insert(UtilisateursCompanion.insert(
          nom: 'Admin',
          prenom: 'Super',
          login: 'admin',
          motDePasseHash: defaultHash,
          role: 'admin',
        ));

        // Insert some default formulas
        await into(formules).insert(FormulesCompanion.insert(nom: 'Access', prixMensuel: 5000));
        await into(formules).insert(FormulesCompanion.insert(nom: 'Evasion', prixMensuel: 10000));
        await into(formules).insert(FormulesCompanion.insert(nom: 'Prestige', prixMensuel: 20000));
      },
    );
  }
}
