import 'package:drift/drift.dart';
import '../../data/database/app_database.dart';

class AbonnementWithDetails {
  final Abonnement abonnement;
  final Vente vente;
  final Client client;
  final Formule formule;
  final Decodeur? decodeur;
  final List<Paiement> paiements;

  AbonnementWithDetails({
    required this.abonnement,
    required this.vente,
    required this.client,
    required this.formule,
    this.decodeur,
    this.paiements = const [],
  });

  bool get estEnRetard {
    if (abonnement.statut != 'actif') return false;
    final now = DateTime.now();
    return abonnement.dateDebut.isBefore(now); // Simplified logic
  }
}

class FinancialStats {
  final double mrr;
  final int abonnementsActifs;
  final int impayes;
  final int resiliationsCeMois;

  FinancialStats({
    required this.mrr,
    required this.abonnementsActifs,
    required this.impayes,
    required this.resiliationsCeMois,
  });
}

class CreatePaiementDto {
  final int abonnementId;
  final double montant;
  final DateTime datePaiement;
  final String mode;
  final String? reference;
  final int agentId;

  CreatePaiementDto({
    required this.abonnementId,
    required this.montant,
    required this.datePaiement,
    required this.mode,
    this.reference,
    required this.agentId,
  });
}

class AbonnementFilter {
  final String? statut;
  final String? searchQuery;

  AbonnementFilter({this.statut, this.searchQuery});
}

class AbonnementRepository {
  final AppDatabase _db;

  AbonnementRepository(this._db);

  Stream<List<AbonnementWithDetails>> watchAll({AbonnementFilter? filter}) {
    var query = _db.select(_db.abonnements).join([
      innerJoin(_db.ventes, _db.ventes.id.equalsExp(_db.abonnements.venteId)),
      innerJoin(_db.clients, _db.clients.id.equalsExp(_db.ventes.clientId)),
      innerJoin(_db.formules, _db.formules.id.equalsExp(_db.ventes.formuleId)),
      leftOuterJoin(_db.decodeurs, _db.decodeurs.id.equalsExp(_db.ventes.decodeurId)),
    ]);

    if (filter != null) {
      if (filter.statut != null && filter.statut!.isNotEmpty) {
        query.where(_db.abonnements.statut.equals(filter.statut!));
      }
      if (filter.searchQuery != null && filter.searchQuery!.isNotEmpty) {
        query.where(
          _db.clients.nom.like('%${filter.searchQuery}%') |
          _db.clients.prenom.like('%${filter.searchQuery}%')
        );
      }
    }

    query.orderBy([OrderingTerm.desc(_db.abonnements.createdAt)]);

    return query.watch().asyncMap((rows) async {
      final List<AbonnementWithDetails> results = [];
      for (final row in rows) {
        final abonnement = row.readTable(_db.abonnements);
        final paiements = await (_db.select(_db.paiements)..where((p) => p.abonnementId.equals(abonnement.id))).get();
        
        results.add(AbonnementWithDetails(
          abonnement: abonnement,
          vente: row.readTable(_db.ventes),
          client: row.readTable(_db.clients),
          formule: row.readTable(_db.formules),
          decodeur: row.readTableOrNull(_db.decodeurs),
          paiements: paiements,
        ));
      }
      return results;
    });
  }

  Future<AbonnementWithDetails?> getById(int id) async {
    final query = _db.select(_db.abonnements).join([
      innerJoin(_db.ventes, _db.ventes.id.equalsExp(_db.abonnements.venteId)),
      innerJoin(_db.clients, _db.clients.id.equalsExp(_db.ventes.clientId)),
      innerJoin(_db.formules, _db.formules.id.equalsExp(_db.ventes.formuleId)),
      leftOuterJoin(_db.decodeurs, _db.decodeurs.id.equalsExp(_db.ventes.decodeurId)),
    ])..where(_db.abonnements.id.equals(id));

    final row = await query.getSingleOrNull();
    if (row == null) return null;

    final abonnement = row.readTable(_db.abonnements);
    final paiements = await (_db.select(_db.paiements)..where((p) => p.abonnementId.equals(abonnement.id))..orderBy([(p) => OrderingTerm.desc(p.datePaiement)])).get();

    return AbonnementWithDetails(
      abonnement: abonnement,
      vente: row.readTable(_db.ventes),
      client: row.readTable(_db.clients),
      formule: row.readTable(_db.formules),
      decodeur: row.readTableOrNull(_db.decodeurs),
      paiements: paiements,
    );
  }

  Future<void> enregistrerPaiement(CreatePaiementDto dto) async {
    await _db.transaction(() async {
      await _db.into(_db.paiements).insert(
        PaiementsCompanion.insert(
          abonnementId: dto.abonnementId,
          montant: dto.montant,
          datePaiement: dto.datePaiement,
          mode: dto.mode,
          reference: Value(dto.reference),
          agentId: dto.agentId,
        ),
      );

      // Si le paiement est effectué, mettre à jour la date de fin
      final abo = await (_db.select(_db.abonnements)..where((a) => a.id.equals(dto.abonnementId))).getSingle();
      
      // Simple logic: add 30 days
      DateTime nouvelleDateFin = (abo.dateFin ?? abo.dateDebut).add(const Duration(days: 30));

      await (_db.update(_db.abonnements)..where((a) => a.id.equals(dto.abonnementId))).write(
        AbonnementsCompanion(
          dateFin: Value(nouvelleDateFin),
          statut: const Value('actif'), // S'il était suspendu
        ),
      );

      await _db.into(_db.auditLogs).insert(
        AuditLogsCompanion.insert(
          utilisateurId: Value(dto.agentId),
          action: 'PAYMENT',
          entite: 'abonnement',
          entiteId: Value(dto.abonnementId),
          details: Value('Paiement de ${dto.montant} enregistré'),
        ),
      );
    });
  }

  Future<void> suspendre(int id, String motif, int agentId) async {
    await _db.transaction(() async {
      await (_db.update(_db.abonnements)..where((a) => a.id.equals(id))).write(
        const AbonnementsCompanion(statut: Value('suspendu')),
      );

      await _db.into(_db.auditLogs).insert(
        AuditLogsCompanion.insert(
          utilisateurId: Value(agentId),
          action: 'SUSPEND',
          entite: 'abonnement',
          entiteId: Value(id),
          details: Value('Suspension: $motif'),
        ),
      );
    });
  }

  Future<void> resilier(int id, String motif, int agentId) async {
    await _db.transaction(() async {
      await (_db.update(_db.abonnements)..where((a) => a.id.equals(id))).write(
        const AbonnementsCompanion(statut: Value('resilie')),
      );

      await _db.into(_db.auditLogs).insert(
        AuditLogsCompanion.insert(
          utilisateurId: Value(agentId),
          action: 'CANCEL',
          entite: 'abonnement',
          entiteId: Value(id),
          details: Value('Résiliation: $motif'),
        ),
      );
    });
  }

  Future<FinancialStats> getFinancialStats(DateTime mois) async {
    // Calcul simple pour la démo
    final abonnements = await _db.select(_db.abonnements).get();
    
    double mrr = 0;
    int actifs = 0;
    int impayes = 0;
    int resiliations = 0;

    for (var a in abonnements) {
      if (a.statut == 'actif') {
        actifs++;
        mrr += a.montantMensuel;
        if (a.dateFin != null && a.dateFin!.isBefore(DateTime.now())) {
          impayes++;
        }
      } else if (a.statut == 'resilie') {
        resiliations++;
      }
    }

    return FinancialStats(
      mrr: mrr,
      abonnementsActifs: actifs,
      impayes: impayes,
      resiliationsCeMois: resiliations,
    );
  }
}
