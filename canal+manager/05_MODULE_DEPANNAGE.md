# 🔧 PHASE 4A — MODULE DÉPANNAGE (SAV)

> **Prérequis** : Phases 1 et 2 terminées. Le dépannage est lié à un client (pas forcément une vente active).
> **Spécificité** : Vue Kanban, arbre de décision interactif, escalade automatique à 48h.

---

## 🎯 Fonctionnalités à Implémenter

1. Vue Kanban des tickets (Ouvert / En cours / Escaladé / Résolu)
2. Ouverture d'un ticket avec catégorisation
3. Arbre de diagnostic interactif par catégorie
4. Enregistrement des étapes de résolution
5. Escalade automatique à 48h
6. Statistiques de performance SAV

---

## ÉCRAN 1 — Vue Kanban des Tickets

### `lib/presentation/depannage/kanban_screen.dart`

**Design Kanban :**
```dart
// Colonnes horizontales scrollables (sur mobile : swipe entre colonnes)
// Sur desktop : 4 colonnes côte à côte
//
// Colonnes :
// ┌────────────────┐ ┌────────────────┐ ┌────────────────┐ ┌────────────────┐
// │ 🔴 OUVERT  (X) │ │ 🟡 EN COURS (X)│ │ 🟠 ESCALADÉ (X)│ │ 🟢 RÉSOLU  (X) │
// │                │ │                │ │                │ │                │
// │  [Ticket card] │ │  [Ticket card] │ │  [Ticket card] │ │  [Ticket card] │
// │  [Ticket card] │ │                │ │                │ │  [Ticket card] │
// └────────────────┘ └────────────────┘ └────────────────┘ └────────────────┘
//
// En-tête colonne : couleur + nom + badge compteur
// Bouton "+" dans la colonne OUVERT pour créer un ticket
//
// Sur mobile : onglets avec compteur en badge
```

**Carte Ticket (TicketCard) :**
```
┌──────────────────────────────────────────┐
│ #1042  ÉCRAN NOIR           ⏰ Il y a 2h │
│ 👤 Nom Client                            │
│ 📱 N° série : XXXXXXXXXX                 │
│ ──────────────────────────────────────── │
│ [Catégorie chip]   Assigné: Prénom Agent │
└──────────────────────────────────────────┘
```
- Ticket escaladé depuis > 48h → bordure orange pulsante (animation)
- Drag & Drop entre colonnes (desktop seulement, avec confirmation)
- Tap → ouvre le détail du ticket

---

## ÉCRAN 2 — Nouveau Ticket

### `lib/presentation/depannage/new_ticket_screen.dart`

```dart
// Formulaire :
//
// Section "Client"
// - Recherche client par nom ou téléphone (autocomplete)
// - Affiche la fiche résumée (nom, décodeur, formule, dernier ticket)
//
// Section "Problème signalé"
// - Catégorie* : 6 boutons sélectionnables en grille 2x3 avec icônes
//   ┌──────────────────┐ ┌──────────────────┐ ┌──────────────────┐
//   │ 📺 Écran noir    │ │ 🔇 Pas de son    │ │ 🔐 Accès refusé  │
//   ┌──────────────────┐ ┌──────────────────┐ ┌──────────────────┐
//   │ 📱 Télécommande  │ │ 🌐 Internet      │ │ ❓ Autre         │
//   Sélectionné → fond rouge 10% + bordure rouge
//
// - Code erreur décodeur : TextField (optionnel, si affiché sur l'écran)
// - Description détaillée* : TextArea 3 lignes minimum
//
// Section "Assignation"
// - Assigné à* : dropdown agents SAV disponibles
//
// Bouton "Ouvrir le ticket" → crée le ticket + ouvre immédiatement l'arbre de diagnostic
```

---

## ÉCRAN 3 — Détail Ticket + Arbre de Diagnostic

### `lib/presentation/depannage/ticket_detail_screen.dart`

**Structure :**

### En-tête
```
┌─────────────────────────────────────────────────────┐
│ Ticket #1042           [Statut actuel badge]         │
│ Ouvert le JJ/MM/AAAA à HH:MM                        │
│ ⏱️ Temps écoulé : X heures                          │
│ Si > 48h → ⚠️ "Escalade requise" en rouge pulsant  │
└─────────────────────────────────────────────────────┘
```

### Section Arbre de Diagnostic Interactif

```dart
// Widget DiagnosticTreeWidget
// Chaque catégorie a son propre arbre de décision (voir ci-dessous)
// Interface : questions séquentielles avec boutons Oui/Non
//
// Question affichée dans une carte bleue :
// ┌──────────────────────────────────────────────────────┐
// │ ❓ Le voyant d'alimentation du décodeur est-il allumé?│
// │                  [✅ OUI]    [❌ NON]                 │
// └──────────────────────────────────────────────────────┘
//
// Réponse sélectionnée → next question ou conseil final
// Breadcrumb en haut : "Q1 > Q2 > Q3" pour voir le chemin
// Bouton "Recommencer" si mauvaise direction
//
// Conseil final (feuille de l'arbre) :
// ┌──────────────────────────────────────────────────────┐
// │ 💡 ACTION RECOMMANDÉE                                │
// │ Vérifiez l'alimentation secteur et remplacez         │
// │ le câble d'alimentation.                             │
// │ [✅ Problème résolu]  [❌ Non résolu]                │
// └──────────────────────────────────────────────────────┘
```

### Arbres de Diagnostic (à implémenter pour 10 scénarios min.)

```dart
// lib/core/data/diagnostic_trees.dart
// Structure de données de l'arbre :
// class DiagNode {
//   final String question;
//   final DiagNode? oui;
//   final DiagNode? non;
//   final String? conseil;  // feuille si non null
//   final bool? escalade;   // true si ce nœud recommande une escalade
// }

// ARBRE 1 — Écran Noir
// Q1: Voyant allumé?
//   OUI → Q2: Image après redémarrage?
//     OUI → Conseil: "Branchez le câble HDMI sur un autre port"
//     NON → Q3: Signal > 0% dans le menu?
//       OUI → Conseil: "Réorienter la parabole, signal faible"
//       NON → Conseil: "Vérifier la connexion câble parabole → décodeur"
//   NON → Q2: Prise électrique fonctionne?
//     OUI → Conseil: "Câble alimentation défectueux → passer en réparation"
//     NON → Conseil: "Problème électrique client — hors du périmètre Canal+"

// ARBRE 2 — Accès Refusé / E30
// Q1: Message affiché?
//   E30 → Conseil: "Carte non autorisée — contacter le support Canal+"
//   Contrat suspendu → Conseil: "Vérifier le statut abonnement"
//   Autre → Q2: Carte insérée correctement?
//     OUI → Conseil: "Nettoyer les contacts dorés de la carte"
//     NON → Conseil: "Réinsérer la carte dans le bon sens"

// [... implémenter 8 autres arbres couvrant les autres catégories]
```

### Section Étapes de Résolution
```dart
// Journal chronologique des actions effectuées
// Chaque étape :
// ┌────────────────────────────────────────────┐
// │ 14:32  Agent Jean  │ A redémarré le décodeur│
// │                    │ → Sans effet           │
// └────────────────────────────────────────────┘
//
// Bouton "+ Ajouter une étape" → bottom sheet avec :
//   - Description de l'action (TextArea)
//   - Résultat (Résolu / En cours / Non résolu)
//   - Checkbox "Recommander escalade en réparation"
```

### Section Actions
```dart
// Boutons selon le statut :
// Ouvert → [Prendre en charge] → statut En cours
// En cours → [Marquer résolu] [Escalader en réparation]
// Escaladé → [Voir le ticket réparation créé]
// Résolu → [Fermer] [Rouvrir]
//
// Si "Escalader en réparation" → crée automatiquement une fiche réparation
//   pré-remplie avec les infos du ticket dépannage
```

---

## SYSTÈME D'ESCALADE AUTOMATIQUE

```dart
// lib/core/services/escalade_service.dart
// Lancé toutes les heures en background (WorkManager ou Timer périodique)
//
// Pour chaque ticket statut 'ouvert' ou 'en_cours' :
//   Si createdAt + 48h < maintenant ET statut != 'escalade' ET != 'resolu' :
//     1. Statut → 'escalade'
//     2. Date escalade → NOW()
//     3. Notification push à l'agent assigné
//     4. Notification push au responsable
//     5. Entrée audit_log
//     6. Si la carte Kanban est ouverte → rafraîchissement automatique (Riverpod stream)
```

---

## ÉCRAN 4 — Statistiques SAV

### `lib/presentation/depannage/sav_stats_screen.dart`

**KPI Cards :**
```
Tickets ce mois | Taux résolution à distance | Temps moyen résolution | Escalades
```

**Graphiques :**
```dart
// BarChart : tickets par catégorie (pannes les plus fréquentes)
//   Trié par volume, couleur rouge pour la catégorie #1

// LineChart : temps moyen de résolution par semaine (tendance)

// PieChart : résolu à distance vs escaladé vs ferme sans résolution

// Table : Top 5 agents par tickets résolus ce mois
```

---

## ✅ Critères de Validation Module Dépannage

- [ ] Kanban avec 4 colonnes fonctionnel
- [ ] Arbre de diagnostic couvre au minimum 10 scénarios
- [ ] Escalade automatique après 48h (testable en changeant la date)
- [ ] Escalade crée automatiquement une fiche réparation
- [ ] Notification envoyée au responsable lors d'une escalade
- [ ] Statistiques : pannes les plus fréquentes affichées en ordre décroissant
- [ ] Chaque ticket a obligatoirement un responsable assigné
