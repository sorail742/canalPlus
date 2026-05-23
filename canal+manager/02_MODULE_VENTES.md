# 💼 PHASE 2A — MODULE VENTES

> **Prérequis** : Phase 1 entièrement terminée et validée.
> **Objectif** : Implémenter le module de gestion des ventes, de la création client jusqu'à la génération du bon de commande PDF.

---

## 🎯 Fonctionnalités à Implémenter

1. Liste des ventes avec filtres et recherche
2. Fiche client complète avec pièces jointes
3. Wizard de nouvelle vente (4 étapes)
4. Génération PDF du bon de commande
5. Gestion du stock de décodeurs
6. Historique par agent / formule / période

---

## ÉCRAN 1 — Liste des Ventes

### `lib/presentation/ventes/ventes_list_screen.dart`

**Design :**
- AppBar avec titre "Ventes" + bouton "+" rouge à droite
- Barre de recherche en haut (fond gris clair, icône loupe, radius 12)
- Filtres en chips horizontaux scrollables : Toutes · En attente · Validées · Annulées
- Filtre date : "Aujourd'hui / Cette semaine / Ce mois / Personnalisé"

**Carte de vente (VenteListItem) :**
```
┌─────────────────────────────────────────────┐
│  Avatar initiales  │  Nom Prénom Client      │
│  (cercle coloré)   │  Formule • N° décodeur  │
│                    │  Date • Agent           │
│                    │          [Statut badge] │
└─────────────────────────────────────────────┘
```
- Avatar : cercle 44px avec couleur générée depuis le nom du client
- Statut badge : En attente (orange) / Validée (vert) / Annulée (rouge)
- Tap → ouvre la fiche vente
- Long press → menu contextuel (Modifier, Valider, Annuler)

**États :**
- Loading → 5 cartes shimmer
- Empty → illustration + "Aucune vente. Créez la première !" + bouton CTA
- Error → message d'erreur + bouton retry

---

## ÉCRAN 2 — Détail Vente

### `lib/presentation/ventes/vente_detail_screen.dart`

**Design :**
- En-tête avec gradient rouge Canal+ et infos principales
- Sections en cartes blanches avec titres en rouge :
  - 👤 **Client** : nom, téléphone, adresse + bouton "Voir fiche"
  - 📦 **Formule** : nom, prix mensuel, canaux inclus
  - 🖥️ **Décodeur** : modèle, N° série, statut
  - 📄 **Documents** : miniatures CNI et justif domicile (tap → plein écran)
  - 📅 **Historique** : timeline des événements de la vente
- Boutons d'action flottants en bas :
  - Si "En attente" → [Annuler] [Valider]
  - Si "Validée" → [Générer PDF]
  - Si "Annulée" → [Motif d'annulation affiché]

**Timeline d'événements :**
```dart
// Widget TimelineWidget
// Chaque événement : date + heure | icône colorée | description
// Connectés par une ligne verticale pointillée
// Dernier événement mis en valeur (cercle plein)
```

---

## ÉCRAN 3 — Wizard Nouvelle Vente (4 étapes)

### `lib/presentation/ventes/new_vente_wizard.dart`

**Design du wizard :**
- Indicateur de progression en haut : 4 cercles connectés par une barre
  - Cercle actif : rouge plein + chiffre blanc
  - Cercle complété : rouge plein + icône check blanc
  - Cercle futur : gris clair + chiffre gris
- Titre de l'étape courante en gros
- Contenu de l'étape dans une carte blanche
- Boutons navigation : [Retour] [Suivant →] ou [Enregistrer ✓]

### Étape 1 — Client

```dart
// Recherche client existant (champ avec autocomplete temps réel)
// OU bouton "Nouveau client" qui ouvre un formulaire inline

// Formulaire nouveau client :
// - Nom* : AppTextField avec icône Person
// - Prénom* : AppTextField
// - Téléphone* : AppTextField avec icône Phone, validation format
// - Adresse : AppTextField multiligne avec icône Location
// - CNI (photo)* : bouton upload avec aperçu miniature
//   → image_picker : appareil photo OU galerie
//   → Aperçu : image dans un rectangle arrondi 16px avec overlay "Modifier"
// - Justificatif domicile* : même comportement
// Validation : CNI et justif obligatoires pour passer à l'étape 2
// Message d'erreur explicite si manquants
```

### Étape 2 — Formule

```dart
// Liste des formules actives en cartes sélectionnables
// Carte formule :
// ┌──────────────────────────────────────┐
// │  [●] NOM FORMULE          XX 000 GNF │
// │       Description courte             │
// │       📺 Canal 1 • Canal 2 • ...     │
// └──────────────────────────────────────┘
// Carte sélectionnée : bordure rouge 2px + fond rouge 5%
// Si aucune formule → bouton "Configurer les formules" (→ admin)
```

### Étape 3 — Décodeur

```dart
// Champ de saisie du numéro de série avec scan QR (icône appareil photo)
// Liste déroulante des décodeurs en stock (modèle + N° série)
// Carte du décodeur sélectionné :
// ┌──────────────────────────────────────┐
// │ 📦 MODÈLE DÉCODEUR                   │
// │    N° Série : XXXXXXXXXXXX           │
// │    Statut : [En stock ●]             │
// └──────────────────────────────────────┘
// Si stock vide → alerte orange + option "Enregistrer sans décodeur"
```

### Étape 4 — Récapitulatif & Validation

```dart
// Résumé de toutes les informations saisies
// Chaque section avec icône et possibilité de "Modifier" (→ retour étape)
// Checkbox "Je confirme l'exactitude des informations"
// Bouton "Créer la vente" (primary, pleine largeur)
// Si succès → SnackBar vert + navigation vers la fiche vente créée
// Si erreur DB → dialog d'erreur avec détail technique (en petit)
```

---

## ÉCRAN 4 — Catalogue & Stock Décodeurs

### `lib/presentation/ventes/stock_screen.dart`

**Design :**
- 4 KPI cards en haut : Total stock / En stock / Vendus / En SAV
- Tableau de données avec colonnes : N° Série | Modèle | Statut | Client | Date
- Filtres par statut
- Bouton "Ajouter décodeur" → form modal simple
- Bouton "Importer CSV" (admin seulement)
- Chaque ligne cliquable → modal avec historique complet du décodeur

---

## 🔧 Repository & Providers

### `lib/data/repositories/vente_repository.dart`
```dart
abstract class IVenteRepository {
  Future<List<VenteWithDetails>> getAll({VenteFilter? filter});
  Future<VenteWithDetails?> getById(int id);
  Future<int> create(CreateVenteDto dto);
  Future<void> valider(int venteId, int agentId);
  Future<void> annuler(int venteId, String motif, int agentId);
  Stream<List<VenteWithDetails>> watchAll({VenteFilter? filter});
}

// VenteWithDetails = jointure Vente + Client + Formule + Décodeur + Agent
// CreateVenteDto = données validées prêtes pour l'insertion
```

### Providers Riverpod
```dart
// ventesListProvider : AsyncNotifierProvider<VentesNotifier, List<VenteWithDetails>>
// venteDetailProvider(id) : FutureProvider.family
// ventesStatsProvider : FutureProvider → stats du mois courant
// stockDecodeursProvider : AsyncNotifierProvider
```

---

## 📄 Génération PDF — Bon de Commande

### `lib/core/pdf/bon_commande_pdf.dart`

**Design du PDF :**

```
╔══════════════════════════════════════════════════════╗
║  [LOGO CANAL+]           BON DE COMMANDE N° 2025-XXX ║
║  Canal+ Manager                        Date: JJ/MM/AAAA║
╠══════════════════════════════════════════════════════╣
║  CLIENT                    │  FORMULE                 ║
║  Nom Prénom                │  NOM FORMULE             ║
║  Téléphone                 │  XX 000 GNF/mois         ║
║  Adresse                   │                          ║
╠══════════════════════════════════════════════════════╣
║  DÉCODEUR ATTRIBUÉ                                    ║
║  Modèle : ...  │  N° Série : ...  │  Statut : Neuf    ║
╠══════════════════════════════════════════════════════╣
║  RÉCAPITULATIF FINANCIER                             ║
║  Frais d'ouverture :              XX 000 GNF         ║
║  Abonnement mensuel :             XX 000 GNF         ║
╠══════════════════════════════════════════════════════╣
║  Signature Agent ___________   Signature Client ___  ║
╚══════════════════════════════════════════════════════╝
```

- Police: Helvetica (incluse dans dart_pdf, pas besoin de Google Fonts)
- Couleur accent: rouge Canal+ (#E4002B)
- En-tête colorée rouge avec texte blanc
- Footer : "Document généré par Canal+ Manager — Confidentiel"
- Numéro de page (si plusieurs pages)

---

## ✅ Critères de Validation Module Ventes

- [ ] Création complète d'un client avec photos via appareil photo
- [ ] Wizard vente 4 étapes sans pouvoir sauter d'étape
- [ ] Blocage à l'étape 4 si CNI ou justif manquant
- [ ] Stock décodeur décrémenté automatiquement à la validation
- [ ] PDF bon de commande généré en < 2 secondes
- [ ] Recherche clients en temps réel (< 300ms)
- [ ] Filtres par statut fonctionnels
- [ ] Audit log créé pour chaque action (créer, valider, annuler)
