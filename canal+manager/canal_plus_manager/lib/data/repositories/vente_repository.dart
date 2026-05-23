import 'package:drift/drift.dart';
import '../../data/database/app_database.dart';

class VenteWithDetails {
  final Vente vente;
  final Client client;
  final Formule formule;
  final Decodeur? decodeur;
  final Utilisateur agent;

  VenteWithDetails({
    required this.vente,
    required this.client,
    required this.formule,
    this.decodeur,
    required this.agent,
  });
}

class CreateVenteDto {
  final int? existingClientId;
  // Si new client
  final String? nom;
  final String? prenom;
  final String? telephone;
  final String? adresse;
  final String? cniPath;
  final String? domicilePath;

  final int formuleId;
  final int? decodeurId;
  final int agentId;

  CreateVenteDto({
    this.existingClientId,
    this.nom,
    this.prenom,
    this.telephone,
    this.adresse,
    this.cniPath,
    this.domicilePath,
    required this.formuleId,
    this.decodeurId,
    required this.agentId,
  });
}

abstract class IVenteRepository {
  Future<List<VenteWithDetails>> getAll({String? statut});
  Future<VenteWithDetails?> getById(int id);
  Future<int> create(CreateVenteDto dto);
  Future<void> valider(int venteId, int agentId);
  Future<void> annuler(int venteId, String motif, int agentId);
  Stream<List<VenteWithDetails>> watchAll({String? statut});
}

class VenteRepository implements IVenteRepository {
  final AppDatabase _db;

  VenteRepository(this._db);

  @override
  Future<List<VenteWithDetails>> getAll({String? statut}) {
    return _buildQuery(statut: statut).get();
  }

  @override
  Stream<List<VenteWithDetails>> watchAll({String? statut}) {
    return _buildQuery(statut: statut).watch();
  }

  @override
  Future<VenteWithDetails?> getById(int id) async {
    final results = await _buildQuery(id: id).get();
    return results.isNotEmpty ? results.first : null;
  }

  Selectable<VenteWithDetails> _buildQuery({int? id, String? statut}) {
    var query = _db.select(_db.ventes).join([
      innerJoin(_db.clients, _db.clients.id.equalsExp(_db.ventes.clientId)),
      innerJoin(_db.formules, _db.formules.id.equalsExp(_db.ventes.formuleId)),
      leftOuterJoin(_db.decodeurs, _db.decodeurs.id.equalsExp(_db.ventes.decodeurId)),
      innerJoin(_db.utilisateurs, _db.utilisateurs.id.equalsExp(_db.ventes.agentId)),
    ]);

    if (id != null) {
      query.where(_db.ventes.id.equals(id));
    }
    if (statut != null && statut.isNotEmpty) {
      query.where(_db.ventes.statut.equals(statut));
    }
    
    query.orderBy([OrderingTerm.desc(_db.ventes.dateVente)]);

    return query.map((row) {
      return VenteWithDetails(
        vente: row.readTable(_db.ventes),
        client: row.readTable(_db.clients),
        formule: row.readTable(_db.formules),
        decodeur: row.readTableOrNull(_db.decodeurs),
        agent: row.readTable(_db.utilisateurs),
      );
    });
  }

  @override
  Future<int> create(CreateVenteDto dto) async {
    return await _db.transaction(() async {
      int clientId = dto.existingClientId ?? 0;
      
      if (dto.existingClientId == null) {
        clientId = await _db.into(_db.clients).insert(
          ClientsCompanion.insert(
            nom: dto.nom!,
            prenom: dto.prenom!,
            telephone: dto.telephone!,
            adresse: Value(dto.adresse),
            cniPath: Value(dto.cniPath),
            domicilePath: Value(dto.domicilePath),
          ),
        );
      }

      final venteId = await _db.into(_db.ventes).insert(
        VentesCompanion.insert(
          clientId: clientId,
          formuleId: dto.formuleId,
          decodeurId: Value(dto.decodeurId),
          agentId: dto.agentId,
          statut: const Value('en_attente'),
        ),
      );

      // Audit log
      await _db.into(_db.auditLogs).insert(
        AuditLogsCompanion.insert(
          utilisateurId: Value(dto.agentId),
          action: 'CREATE',
          entite: 'vente',
          entiteId: Value(venteId),
        ),
      );

      return venteId;
    });
  }

  @override
  Future<void> valider(int venteId, int agentId) async {
    await _db.transaction(() async {
      await (_db.update(_db.ventes)..where((t) => t.id.equals(venteId))).write(
        VentesCompanion(
          statut: const Value('validee'),
          dateValidation: Value(DateTime.now()),
        ),
      );

      // Changer statut décodeur si existant
      final vente = await (_db.select(_db.ventes)..where((t) => t.id.equals(venteId))).getSingle();
      if (vente.decodeurId != null) {
         await (_db.update(_db.decodeurs)..where((t) => t.id.equals(vente.decodeurId!))).write(
           const DecodeursCompanion(statut: Value('vendu'))
         );
      }

      // Audit log
      await _db.into(_db.auditLogs).insert(
        AuditLogsCompanion.insert(
          utilisateurId: Value(agentId),
          action: 'VALIDATE',
          entite: 'vente',
          entiteId: Value(venteId),
        ),
      );
    });
  }

  @override
  Future<void> annuler(int venteId, String motif, int agentId) async {
    await _db.transaction(() async {
      await (_db.update(_db.ventes)..where((t) => t.id.equals(venteId))).write(
        VentesCompanion(
          statut: const Value('annulee'),
          motifAnnulation: Value(motif),
        ),
      );

      // Audit log
      await _db.into(_db.auditLogs).insert(
        AuditLogsCompanion.insert(
          utilisateurId: Value(agentId),
          action: 'CANCEL',
          entite: 'vente',
          entiteId: Value(venteId),
          details: Value('Motif: $motif'),
        ),
      );
    });
  }
}
