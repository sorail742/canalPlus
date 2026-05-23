# 🔩 PHASE 4B — MODULE RÉPARATIONS

> **Prérequis** : Module Dépannage terminé (les réparations peuvent être créées depuis une escalade).

---

## 🎯 Fonctionnalités à Implémenter

1. Pipeline de réparation (6 états)
2. Enregistrement matériel avec vérification garantie
3. Génération de devis (hors garantie)
4. Validation devis par le client
5. Suivi des pièces détachées
6. Bordereau de restitution PDF signé

---

## ÉCRAN 1 — Pipeline des Réparations

### `lib/presentation/reparations/reparations_pipeline_screen.dart`

**Design Pipeline :**
```
Vue horizontale scrollable (similaire Kanban mais avec 6 étapes linéaires)

  REÇU    DIAGNOSTIQUÉ   ATT. PIÈCES   RÉPARÉ   RESTITUÉ   IRRÉPARABLE
  (XX)       (XX)           (XX)        (XX)      (XX)         (XX)
  ────────────────────────────────────────────────────────────────────
  [card]     [card]         [card]      [card]    [card]       [card]

Flèche de progression entre chaque colonne
Colonne "Attente Pièces" : alerte si > 10 jours (bordure orange)
Colonne "Irréparable" : fond légèrement grisé
```

**Carte Réparation :**
```
┌────────────────────────────────────────────┐
│ #REP-042          [Sous garantie ✓] ou rien│
│ Nom Client                                 │
│ Modèle Décodeur • N° série                 │
│ Défaut : description courte                │
│ Reçu le JJ/MM  • ⏱️ X jours              │
│ Si > 10j en attente pièces → ⚠️           │
└────────────────────────────────────────────┘
```

---

## ÉCRAN 2 — Nouvelle Réparation

### `lib/presentation/reparations/new_reparation_screen.dart`

```dart
// Section "Matériel"
// - Numéro de série décodeur* : TextField + scan
//   → Si trouvé en base → affiche : modèle, client, date achat
//   → Si non trouvé → saisie manuelle (modèle + client)
//
// Section "Vérification Garantie" (automatique si décodeur trouvé)
// ┌──────────────────────────────────────────────────────────────┐
// │ 📅 Date d'achat : JJ/MM/AAAA                                │
// │ ✅ SOUS GARANTIE — Expire le JJ/MM/AAAA (dans X jours)      │
// │ OU                                                           │
// │ ❌ HORS GARANTIE — Expiré depuis X jours                    │
// └──────────────────────────────────────────────────────────────┘
// Calcul : date_achat + 24 mois
//
// Section "Défaut constaté"
// - Description du problème* : TextArea
// - Statut du matériel à l'arrivée : dropdown
//   (Complet / Sans télécommande / Boîtier endommagé / Autre)
//
// Section "Lien ticket dépannage" (si escalade)
// - Affiche le ticket d'origine (en lecture seule)
//
// Bouton "Enregistrer la réception" → statut = 'recu'
```

---

## ÉCRAN 3 — Détail Réparation

### `lib/presentation/reparations/reparation_detail_screen.dart`

**En-tête avec progression visuelle :**
```dart
// Barre de progression linéaire en haut montrant les 6 étapes
// Étape actuelle en rouge, étapes passées en gris, futures en pointillé
// ○──○──●──○──○──○
// REC  DIA  ATP  REP  RES  IRR
```

### Section Diagnostic et Devis (si hors garantie)

```dart
// Workflow hors garantie :
// 1. Technicien saisit le diagnostic :
//    - Pannes identifiées (liste avec +)
//    - Pièces nécessaires (liste avec +)
//
// 2. Widget DevisBuilder :
//    Tableau dynamique :
//    ┌──────────────────────┬──────┬──────────┬──────────┐
//    │ Description          │ Qté  │ P.U.     │ Total    │
//    ├──────────────────────┼──────┼──────────┼──────────┤
//    │ Condensateur         │  2   │ 5 000    │ 10 000   │
//    │ Main d'œuvre         │  1   │ 20 000   │ 20 000   │
//    ├──────────────────────┼──────┼──────────┼──────────┤
//    │                      │      │ HT       │ 30 000   │
//    │                      │      │ TVA 18%  │  5 400   │
//    │                      │      │ TTC      │ 35 400   │
//    └──────────────────────┴──────┴──────────┴──────────┘
//    Bouton "+ Ajouter une ligne"
//    Calcul TTC automatique
//
// 3. Bouton "Générer et envoyer le devis" → PDF + statut devis = 'en_attente'
//
// 4. Section "Validation client" :
//    [✅ Client a validé le devis]  [❌ Client a refusé le devis]
//    → Validé → peut procéder à la réparation
//    → Refusé → statut → 'restitue' (sans réparation) + bordereau
//    RÈGLE BLOQUANTE : sans validation devis, le bouton "Marquer réparé" est grisé
```

### Section sous garantie
```dart
// Affichage simple :
// "✅ RÉPARATION SAV — Aucun devis requis"
// + champ "Notes de réparation" pour le technicien
```

### Section Suivi des Pièces
```dart
// Si statut = 'attente_pieces' :
//   Champs :
//   - Date commande pièces
//   - Fournisseur (TextField)
//   - Date livraison estimée
//   - Notes
//   Timer visible : "En attente depuis X jours"
//   Si > 10 jours → alerte et badge sur la carte du pipeline
```

### Section Boutons d'Action
```dart
// Navigation dans le pipeline :
// recu          → [Commencer le diagnostic]
// diagnostique  → [Commander les pièces] [Marquer réparé] [Irréparable]
// attente_pieces → [Pièces reçues → Reprendre]
// repare        → [Restituer au client] → génère bordereau PDF
// Bouton "Irréparable" → dialog confirmation + bordereau de non-réparabilité
```

---

## MODAL — Bordereau de Restitution

```dart
// Avant de passer au statut 'restitue' :
// Capturer la signature du client (même widget signature que installations)
// Date et heure automatiques
// Générer et archiver le PDF bordereau
```

---

## 📄 Génération PDF — Devis de Réparation

```
╔══════════════════════════════════════════════════════╗
║ [LOGO]  DEVIS DE RÉPARATION N° DEV-2025-XXX          ║
║         Canal+ Manager                  JJ/MM/AAAA  ║
╠══════════════════════════════════════════════════════╣
║ CLIENT                     │ MATÉRIEL                ║
║ Nom Prénom                 │ Marque / Modèle          ║
║ Téléphone                  │ N° Série                 ║
║                            │ Garantie : NON           ║
╠══════════════════════════════════════════════════════╣
║ DIAGNOSTIC                                           ║
║ [Description des pannes identifiées]                 ║
╠══════════════════════════════════════════════════════╣
║ DÉTAIL DES TRAVAUX                                   ║
║ Description          Qté    P.U.      Total          ║
║ ──────────────────────────────────────────────────── ║
║ Condensateur          2    5 000     10 000 GNF      ║
║ Main d'oeuvre         1   20 000     20 000 GNF      ║
║ ────────────────────────────────────────────────────  ║
║                           Montant HT  30 000 GNF    ║
║                           TVA 18%      5 400 GNF    ║
║                           TOTAL TTC   35 400 GNF    ║
╠══════════════════════════════════════════════════════╣
║ VALIDITÉ : Ce devis est valable 15 jours.            ║
║                                                      ║
║ Signature Technicien      Bon pour accord client     ║
║ ___________________       ___________________        ║
╚══════════════════════════════════════════════════════╝
```

---

## 📄 Génération PDF — Bordereau de Restitution

```
╔══════════════════════════════════════════════════════╗
║ BORDEREAU DE RESTITUTION N° BOR-2025-XXX             ║
║ JJ/MM/AAAA HH:MM                                     ║
╠══════════════════════════════════════════════════════╣
║ Le matériel ci-dessous a été restitué à son          ║
║ propriétaire dans l'état indiqué.                    ║
╠══════════════════════════════════════════════════════╣
║ CLIENT : Nom Prénom — Téléphone                      ║
║ MATÉRIEL : Marque Modèle — N° Série                  ║
║ ÉTAT : Réparé / Non-réparable (motif)                ║
║ TRAVAUX EFFECTUÉS : [liste]                          ║
║ MONTANT RÉGLÉ : XX 000 GNF (si hors garantie)        ║
╠══════════════════════════════════════════════════════╣
║ Signature Technicien      Signature Client           ║
║ ___________________       [IMAGE SIGNATURE]          ║
╚══════════════════════════════════════════════════════╝
```

---

## ✅ Critères de Validation Module Réparations

- [ ] Calcul garantie correct (date achat + 24 mois) — tester avec une date à 23m23j
- [ ] Sous garantie → impossible de créer un devis
- [ ] Hors garantie → impossible de marquer réparé sans validation devis
- [ ] Alerte visible si appareil en attente pièces > 10 jours
- [ ] Alerte si appareil non récupéré > 30 jours après "Réparé"
- [ ] PDF devis généré avec calcul TTC correct
- [ ] Bordereau avec signature archivé
- [ ] Refus de devis → bordereau de restitution sans frais
