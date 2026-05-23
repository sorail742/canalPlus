# 📊 PHASE 5A — TABLEAU DE BORD & RAPPORTS

> **Prérequis** : Tous les modules fonctionnels (données réelles disponibles).
> **Cible utilisateur** : Responsable d'agence et Administrateur.
> **Objectif** : Vue 360° de l'activité Canal+ en temps réel, avec export PDF et CSV.

---

## ÉCRAN 1 — Tableau de Bord Principal

### `lib/presentation/dashboard/dashboard_screen.dart`

> **Design obsession** : Ce dashboard doit avoir l'air d'un outil de BI professionnel, pas d'une app Flutter générique. Chaque chiffre doit être lisible en 3 secondes. Utilise des animations de comptage pour les KPIs au chargement.

---

### Ligne 1 — KPI Cards Critiques (4 cartes)

```dart
// Widget KpiCard :
// - Titre en gris secondaire (14px, uppercase, letterspacing)
// - Valeur principale animée (comptage de 0 vers la valeur finale, 800ms)
//   → Police JetBrains Mono 28px, bold
// - Delta vs mois précédent : "+X%" en vert ou "-X%" en rouge avec flèche
// - Icône dans un cercle coloré (fond couleur clair)
// - Ombre légère (shadowCard)
// - Tap → navigue vers la section correspondante

┌──────────────────┐ ┌──────────────────┐ ┌──────────────────┐ ┌──────────────────┐
│ 📦 VENTES        │ │ 💳 ABONNEMENTS   │ │ 🎫 TICKETS       │ │ 💰 MRR          │
│                  │ │                  │ │                  │ │                  │
│       42         │ │      387         │ │       12         │ │  4 850 000 GNF   │
│   Ce mois        │ │   Actifs         │ │   Ouverts        │ │   Ce mois        │
│   ▲ +18%         │ │   ▲ +5%          │ │   ▼ -3 vs hier   │ │   ▲ +12%         │
└──────────────────┘ └──────────────────┘ └──────────────────┘ └──────────────────┘
```

---

### Ligne 2 — Graphique Principal + Activité Récente

```dart
// GAUCHE (65% largeur desktop, 100% mobile) :
// Graphique "Ventes & Abonnements — 12 derniers mois"
// LineChart (fl_chart) avec 2 courbes :
//   - Courbe 1 : Nouvelles ventes (rouge Canal+, points visibles)
//   - Courbe 2 : MRR en GNF / 1000 (noir, ligne pointillée)
// Légende en haut du graphique
// Tooltip au survol/tap : date + valeurs
// Axe X : noms des mois abrégés
// Axe Y : valeurs auto-échelonnées

// DROITE (35% largeur desktop) :
// Card "Activité récente" — flux chronologique des derniers événements
// ┌──────────────────────────────────────────────────────┐
// │ Activité récente                                      │
// │                                              [Voir +] │
// │ ──────────────────────────────────────────────────── │
// │ 🔵 ● Jean B. a créé la vente #V-1045     il y a 5m  │
// │ 🟢 ● Abonnement #A-234 payé (50 000 GNF) il y a 12m │
// │ 🟡 ● Installation #I-89 planifiée         il y a 1h  │
// │ 🔴 ● Ticket #T-042 escaladé               il y a 2h  │
// │ 🟢 ● Réparation #R-012 restituée          il y a 3h  │
// └──────────────────────────────────────────────────────┘
// Chaque ligne cliquable → ouvre l'entité correspondante
// Mise à jour en temps réel via stream Riverpod
```

---

### Ligne 3 — Alertes & Actions Urgentes

```dart
// Section "Attention requise" avec fond orange très clair, bordure orange
// Icône ⚠️ dans un cercle orange
//
// Liste des alertes actives (triées par urgence) :
// - Tickets ouverts depuis > 48h : "X tickets nécessitent une escalade"
// - Abonnements impayés > 15j : "X abonnements seront suspendus"
// - Appareils en réparation > 30j non récupérés : "X appareils en attente"
// - Stock décodeurs < seuil : "Stock critique : X décodeurs restants"
//
// Chaque alerte a un bouton "Voir" qui navigue vers la liste filtrée
// Si aucune alerte → section verte "Tout est en ordre ✓"
```

---

### Ligne 4 — Grille secondaire (4 mini-charts)

```dart
// ┌─────────────────────┐ ┌─────────────────────┐
// │ Répartition formules│ │ Taux résolution SAV  │
// │ [PieChart]          │ │ [Gauge 0-100%]       │
// │ Formule A: 45%      │ │       78%            │
// │ Formule B: 32%      │ │ ████████░░  Bien !   │
// │ Formule C: 23%      │ │                      │
// └─────────────────────┘ └─────────────────────┘
// ┌─────────────────────┐ ┌─────────────────────┐
// │ Paiements ce mois   │ │ Performance agents  │
// │ [BarChart vertical] │ │ [Tableau top 3]     │
// │ Reçus vs Attendus   │ │ 1. Jean B.  42 ventes│
// │                     │ │ 2. Marie D. 38 ventes│
// └─────────────────────┘ └─────────────────────┘
```

---

### Comportement Responsive

```dart
// Desktop > 1200px :
//   Layout en grille : 4 KPIs / Graphique+Activité / Alertes / 4 mini-charts
//   Sidebar visible en permanence

// Tablet 600-1200px :
//   KPIs : 2 colonnes
//   Graphique pleine largeur
//   Mini-charts : 2 colonnes

// Mobile < 600px :
//   KPIs : scroll horizontal (snap)
//   Graphique pleine largeur, hauteur réduite (200px)
//   Alertes en cartes empilées
```

---

## ÉCRAN 2 — Rapports & Exports

### `lib/presentation/rapports/rapports_screen.dart`

**Design :**
- Onglets : Ventes | Paiements | Performances | Activité

**Pour chaque onglet :**
```dart
// Filtres en haut :
// - Période : Aujourd'hui / Semaine / Mois / Trimestre / Personnalisé
//   → Si "Personnalisé" : DateRangePicker
// - Agent / Technicien (si admin) : dropdown ou "Tous"
// - Formule (onglet ventes) : dropdown
//
// Tableau de données scrollable (DataTable ou custom)
// Colonnes cliquables pour tri croissant/décroissant
// Pagination : 20 lignes par page
//
// Barre d'actions en bas :
// [📊 Voir graphique]  [📄 Exporter PDF]  [📋 Exporter CSV]
```

### Export PDF — Rapport de Ventes
```dart
// lib/core/pdf/rapport_ventes_pdf.dart
// En-tête Canal+ Manager + Logo + Période
// Titre : "Rapport des Ventes — Du JJ/MM au JJ/MM/AAAA"
// Tableau paginé avec :
//   N° Vente | Date | Client | Formule | Décodeur | Agent | Statut | Montant
// Récapitulatif en bas de dernière page :
//   Total ventes | Total validées | Total annulées | CA total
// Footer : généré le JJ/MM/AAAA à HH:MM par [Utilisateur]
```

### Export CSV — Données brutes
```dart
// lib/core/export/csv_exporter.dart
// Génère un fichier CSV UTF-8 avec BOM (pour Excel)
// Séparateur : point-virgule (standard France)
// Première ligne : en-têtes des colonnes
// Formatage des dates : JJ/MM/AAAA
// Formatage des montants : sans symbole (géré par Excel)
// Ouvre le panneau de partage natif (printing.share)
```

---

## ÉCRAN 3 — Gestion Clients (Vue Globale)

### `lib/presentation/clients/clients_list_screen.dart`

**Design :**
- SearchBar en haut avec icône loupe
- Filtre rapide : Tous / Abonnés actifs / En retard / Résiliés
- Liste avec avatars colorés

**Carte Client :**
```
┌──────────────────────────────────────────────────────┐
│ [Avatar]  NOM PRÉNOM                  [Statut badge] │
│           📱 +224 XX XX XX XX                        │
│           📍 Adresse courte                          │
│           Abonnement: Formule X • depuis JJ/MM/AAAA  │
└──────────────────────────────────────────────────────┘
```

### Fiche Client Complète

```dart
// Onglets : Infos | Abonnements | Ventes | Tickets | Réparations

// Onglet Infos :
//   - Photo CNI et justif domicile (miniatures cliquables → plein écran)
//   - Coordonnées complètes
//   - Historique chronologique de toutes les interactions

// Onglet Abonnements :
//   - Liste de tous ses abonnements avec statut et montant

// Onglet Ventes :
//   - Toutes ses ventes avec décodeurs

// Onglet Tickets :
//   - Tous ses tickets SAV avec statut

// Onglet Réparations :
//   - Toutes ses réparations
```

---

## ✅ Critères de Validation Dashboard & Rapports

- [ ] KPI chargés en < 500ms depuis SQLite
- [ ] Animation de comptage sur tous les KPIs
- [ ] Graphique 12 mois sans frame drop (60fps)
- [ ] Alertes en temps réel (stream Riverpod)
- [ ] Export PDF rapport de ventes fonctionnel et lisible
- [ ] Export CSV ouvert correctement par Excel (encodage UTF-8 BOM)
- [ ] Filtres de date fonctionnels sur tous les rapports
- [ ] Dashboard responsive sur mobile, tablet et desktop
