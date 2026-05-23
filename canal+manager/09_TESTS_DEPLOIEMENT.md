# 🧪 PHASE 5C — TESTS, DÉPLOIEMENT & LIVRABLES FINAUX

---

## STRATÉGIE DE TESTS

> Objectif minimal : **couverture tests > 70%** (critère d'acceptation du CDC)

---

## Tests Unitaires

### `test/domain/usecases/`

```dart
// Pour chaque use case, écrire des tests unitaires :

// test/domain/usecases/vente_usecases_test.dart
// ✅ Création vente réussie avec toutes les données valides
// ✅ Blocage si CNI manquante
// ✅ Blocage si justif domicile manquant
// ✅ Stock décodeur décrémenté à la validation
// ✅ Annulation avec motif crée l'audit log

// test/domain/usecases/abonnement_usecases_test.dart
// ✅ Alerte J-7 générée correctement
// ✅ Suspension automatique à J+15
// ✅ Calcul MRR correct
// ✅ Changement formule au prochain cycle

// test/domain/usecases/installation_usecases_test.dart
// ✅ Blocage clôture si signal < 65%
// ✅ Blocage si checklist incomplète
// ✅ Rapport non modifiable après signature

// test/domain/usecases/garantie_test.dart
// ✅ Sous garantie : date achat + 23 mois → vrai
// ✅ Hors garantie : date achat + 25 mois → faux
// ✅ Exactement 24 mois → sous garantie (limite incluse)
// ✅ 24 mois + 1 jour → hors garantie

// test/core/pdf/pdf_generation_test.dart
// ✅ PDF bon de commande généré en < 2s
// ✅ PDF rapport installation généré en < 2s
// ✅ PDF devis réparation avec calcul TVA correct
```

---

## Tests d'Intégration

### `integration_test/`

```dart
// Scénario 1 : Cycle de vie complet d'une vente
// 1. Login admin
// 2. Créer un client
// 3. Ouvrir le wizard vente
// 4. Sélectionner une formule
// 5. Assigner un décodeur
// 6. Valider → vérifier que le stock est décrémenté
// 7. Vérifier que le bon de commande PDF est généré

// Scénario 2 : Cycle paiement et suspension
// 1. Créer un abonnement
// 2. Simuler une date J+15 sans paiement
// 3. Vérifier la suspension automatique
// 4. Enregistrer un paiement
// 5. Vérifier la réactivation

// Scénario 3 : Ticket → Escalade → Réparation
// 1. Créer un ticket dépannage
// 2. Simuler 49h sans action
// 3. Vérifier l'escalade automatique
// 4. Vérifier la création automatique de la fiche réparation

// Scénario 4 : Installation avec blocage signal
// 1. Créer un ordre d'installation
// 2. Saisir un signal de 60%
// 3. Vérifier que le bouton "Clôturer" est désactivé
// 4. Corriger le signal à 75%
// 5. Compléter la checklist
// 6. Ajouter une photo
// 7. Capturer une signature
// 8. Clôturer et vérifier le PDF généré
```

---

## Tests UI (Golden Tests)

```dart
// test/widgets/golden/
// Capturer des screenshots de référence pour les composants clés :
// - KpiCard (4 variantes : normal, alerte, positif, négatif)
// - AbonnementCard (tous statuts)
// - TicketCard (tous statuts, dont ticket escaladé)
// - StatusBadge (tous statuts)
// - EmptyStateWidget
// - LoginScreen
// - Dashboard en mode mobile et desktop
```

---

## CONFIGURATION DE BUILD

### Android — `android/app/build.gradle`
```groovy
// applicationId: "com.canalplus.manager"
// minSdkVersion: 26 (Android 8.0)
// targetSdkVersion: 34
// versionCode: 1
// versionName: "1.0.0"
// Keystore signé avec un alias "canal_plus_key"
// Obfuscation activée pour le release build
```

### Windows — `windows/runner/`
```dart
// Icône personnalisée Canal+ (rouge)
// Manifest avec permissions : lecture/écriture fichiers locaux
// Installateur NSIS ou MSIX pour distribution
```

---

## MIGRATION DE BASE DE DONNÉES

### `lib/data/database/migrations/`

```dart
// Migration v1 (initiale) : crée toutes les tables
// Migration v2 (exemple futur) : ajout colonne X à la table Y
//
// Strategy de migration drift :
// @override
// MigrationStrategy get migration => MigrationStrategy(
//   onCreate: (m, details) async {
//     await m.createAll();
//     await _insertInitialData();
//   },
//   onUpgrade: (m, from, to) async {
//     if (from < 2) await m.addColumn(clients, clients.email);
//     // etc.
//   },
// );
//
// Données initiales :
// - Utilisateur admin (login: admin, mdp: Admin@2025)
// - 4 formules Canal+ de démonstration :
//   → Access (15 000 GNF/mois)
//   → Evasion (25 000 GNF/mois)
//   → Tout Canal+ (45 000 GNF/mois)
//   → Canal+ Pro (65 000 GNF/mois)
// - 5 décodeurs en stock pour les tests
```

---

## FICHIER DE CONFIGURATION

### `assets/config.yaml`

```yaml
# config.yaml — Canal+ Manager v1.0.0
agence:
  nom: "Agence Canal+ [Ville]"
  adresse: ""
  telephone: ""
  logo_path: ""

abonnements:
  alerte_j7: true
  alerte_j1: true
  alerte_j3_impaye: true
  suspension_auto_jours: 15
  heure_alerte: "08:00"

stock:
  seuil_alerte_minimum: 5

securite:
  verrouillage_auto_minutes: 5
  tentatives_max: 5
  blocage_secondes: 30

installation:
  signal_minimum_pct: 65
  checklist_items:
    - "Orientation parabole correcte"
    - "Niveau du signal ≥ 65%"
    - "Test son fonctionnel"
    - "Test image fonctionnel"
    - "Activation de la carte effectuée"
    - "Test internet (si applicable)"
    - "Câblage proprement fixé"
    - "Notice remise au client"

reparation:
  garantie_mois: 24
  alerte_attente_pieces_jours: 10
  alerte_non_recupere_jours: 30

pdf:
  tva_taux: 0.18
  devis_validite_jours: 15
```

---

## DOCUMENTATION TECHNIQUE

### `docs/architecture.md`
```markdown
# Architecture Canal+ Manager

## Diagramme des couches
[Texte ASCII ou Mermaid montrant les 3 couches]

## Flux de données
[Schéma : UI → Provider → UseCase → Repository → DAO → SQLite]

## Description des tables
[Pour chaque table : rôle, colonnes clés, relations]

## Migrations
[Historique des versions de schéma]
```

### Manuels Utilisateur (un PDF par rôle)

**Structure type :**
```
Couverture Canal+ Manager
1. Connexion à l'application
2. Présentation de l'interface
3. Opérations courantes (captures d'écran)
4. FAQ / Questions fréquentes
5. Contacts support
```

---

## CHECKLIST FINALE DE LIVRAISON

```
□ Code source Flutter complet sur dépôt Git (main + tags version)
□ APK Android signé (canal_plus_manager_v1.0.0.apk)
□ Exécutable Windows installateur (.exe ou .msix)
□ Script migration SQLite versionné (drift)
□ Documentation technique (docs/architecture.md)
□ Manuel utilisateur Agent (PDF)
□ Manuel utilisateur Technicien (PDF)
□ Manuel utilisateur Responsable (PDF)
□ Manuel Administrateur (PDF)
□ config.yaml exemple renseigné
□ Rapport tests : couverture > 70% (flutter test --coverage)
□ Rapport golden tests (aucune régression UI)
□ Zéro erreur dart analyze
□ Zéro warning flutter build --release
□ README.md avec instructions de déploiement
```
