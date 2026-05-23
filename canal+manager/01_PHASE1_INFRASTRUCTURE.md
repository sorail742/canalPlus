# 🏗️ PHASE 1 — INFRASTRUCTURE, BASE DE DONNÉES & AUTHENTIFICATION

> **Prérequis** : Lire `00_PROJECT_OVERVIEW.md` en entier avant de commencer.
> **Durée estimée** : 3 semaines
> **Livrable** : Projet Flutter fonctionnel avec navigation, thème, DB migrée et authentification

---

## 🎯 Objectif de cette Phase

Mettre en place les fondations solides du projet :
1. Projet Flutter initialisé avec architecture Clean
2. Thème Canal+ premium implémenté dans chaque pixel
3. Schéma SQLite complet via drift avec migrations
4. Authentification locale sécurisée
5. Navigation go_router configurée avec guards
6. Composants UI réutilisables du design system

---

## ÉTAPE 1 — Création du projet & structure

```bash
flutter create canal_plus_manager --org com.canalplus --platforms android,ios,windows,macos,linux
```

Crée immédiatement la structure de dossiers décrite dans `00_PROJECT_OVERVIEW.md`. Ne laisse aucun dossier vide — crée un fichier `.gitkeep` ou le premier fichier de chaque dossier.

---

## ÉTAPE 2 — Thème Premium Canal+

### `lib/core/theme/app_colors.dart`
Implémente exactement les couleurs définies dans `00_PROJECT_OVERVIEW.md`.

### `lib/core/theme/app_dimensions.dart`
```dart
class AppDimensions {
  // Spacing
  static const xs   = 4.0;
  static const sm   = 8.0;
  static const md   = 16.0;
  static const lg   = 24.0;
  static const xl   = 32.0;
  static const xxl  = 48.0;

  // Border radius
  static const radiusSm  = 8.0;
  static const radiusMd  = 12.0;
  static const radiusLg  = 16.0;
  static const radiusXl  = 24.0;
  static const radiusFull = 100.0;

  // Composants
  static const buttonHeight    = 52.0;
  static const inputHeight     = 56.0;
  static const appBarHeight    = 64.0;
  static const bottomNavHeight = 72.0;
  static const sidebarWidth    = 256.0;
  static const cardElevation   = 0.0;  // On utilise des ombres custom

  // Ombres
  static const shadowCard = [
    BoxShadow(
      color: Color(0x0F000000),
      blurRadius: 16,
      offset: Offset(0, 4),
      spreadRadius: 0,
    ),
  ];
  static const shadowButton = [
    BoxShadow(
      color: Color(0x40E4002B),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];
}
```

### `lib/core/theme/app_theme.dart`
```dart
// Crée un ThemeData complet Material 3 surchargé avec les couleurs Canal+
// ColorScheme.fromSeed avec seedColor = AppColors.canalRed
// Surcharge :
//   - AppBarTheme : fond blanc, ombre subtile, titre Inter Bold 18
//   - CardTheme : border radius 16, elevation 0
//   - ElevatedButtonTheme : shape radius 12, hauteur 52
//   - InputDecorationTheme : bordures arrondies 12, focus rouge Canal+
//   - BottomNavigationBarTheme : selected = rouge Canal+
//   - NavigationRailTheme : selected indicator = rouge Canal+ 15% opacity
//   - SnackBarTheme : fond noir profond, texte blanc, radius 12
//   - DialogTheme : radius 20, surface blanc
//   - ChipTheme : radius 20
```

---

## ÉTAPE 3 — Composants Réutilisables

### `lib/core/widgets/app_card.dart`
```dart
// Widget AppCard avec :
// - child : Widget
// - padding : EdgeInsets (défaut 20)
// - onTap : VoidCallback? (si renseigné → InkWell avec splash rouge 10%)
// - borderColor : Color? (bordure optionnelle)
// - gradient : Gradient? (pour cartes KPI)
// Animation : sur onTap → légère pulsation scale 0.99
```

### `lib/core/widgets/app_button.dart`
```dart
// Variants enum : primary, secondary, danger, ghost, text
// Paramètres : label, onPressed, icon, isLoading, isFullWidth
// isLoading → remplace le label par un CircularProgressIndicator blanc 16px
// Tous ont height: 52, radius: 12
// Primary → ombre rouge (shadowButton) pour effet premium
```

### `lib/core/widgets/status_badge.dart`
```dart
// Prend un enum générique StatusType avec méthode .color et .label
// Ou prend directement (label, backgroundColor, textColor)
// Petite pilule : radius 20, padding H:10 V:4, fontSize 12, fontWeight 600
```

### `lib/core/widgets/app_text_field.dart`
```dart
// Label flottant au-dessus
// prefixIcon obligatoire
// suffixIcon optionnel
// validator optionnel
// errorText sous le champ en rouge
// maxLines, obscureText, keyboardType
// Focus border : 2px rouge Canal+ avec légère ombre rouge
```

### `lib/core/widgets/empty_state_widget.dart`
```dart
// icon : IconData (grand, 72px, couleur gris clair)
// title : String (gros, centré)
// subtitle : String (gris, centré)
// action : AppButton? (CTA optionnel)
// Légère animation flutter_animate : fadeIn + slideY
```

### `lib/core/widgets/loading_shimmer.dart`
```dart
// Utilise le package shimmer
// Variants : card, list, kpi
// Reproduit exactement la forme du contenu chargé
// Couleurs shimmer : baseColor #F3F4F6, highlightColor #FAFAFA
```

### `lib/core/widgets/confirmation_dialog.dart`
```dart
// Titre + message + 2 boutons (Annuler / Confirmer)
// Confirmer peut être rouge si action destructive
// Icône en haut centrée dans un cercle coloré selon le type
// Types : info (bleu), warning (orange), danger (rouge)
```

---

## ÉTAPE 4 — Base de Données (drift)

### `lib/data/database/tables/`

Implémente chaque table avec drift en respectant EXACTEMENT ce schéma :

#### `clients_table.dart`
```dart
class Clients extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nom => text().withLength(min: 1, max: 100)();
  TextColumn get prenom => text().withLength(min: 1, max: 100)();
  TextColumn get telephone => text().withLength(min: 8, max: 20)();
  TextColumn get adresse => text().nullable()();
  TextColumn get cniPath => text().nullable()();        // chemin local photo CNI
  TextColumn get domicilePath => text().nullable()();   // justificatif de domicile
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().nullable()();
}
```

#### `decodeurs_table.dart`
```dart
class Decodeurs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get numeroSerie => text().unique()();
  TextColumn get modele => text()();
  // statut : 'stock' | 'vendu' | 'sav' | 'hors_service'
  TextColumn get statut => text().withDefault(const Constant('stock'))();
  IntColumn get clientId => integer().nullable().references(Clients, #id)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
```

#### `formules_table.dart`
```dart
class Formules extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nom => text()();
  RealColumn get prixMensuel => real()();
  TextColumn get description => text().nullable()();
  BoolColumn get actif => boolean().withDefault(const Constant(true))();
  TextColumn get canaux => text().nullable()(); // JSON list des chaînes incluses
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
```

#### `ventes_table.dart`
```dart
class Ventes extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get clientId => integer().references(Clients, #id)();
  IntColumn get formuleId => integer().references(Formules, #id)();
  IntColumn get decodeurId => integer().nullable().references(Decodeurs, #id)();
  IntColumn get agentId => integer().references(Utilisateurs, #id)();
  // statut : 'en_attente' | 'validee' | 'annulee'
  TextColumn get statut => text().withDefault(const Constant('en_attente'))();
  TextColumn get motifAnnulation => text().nullable()();
  DateTimeColumn get dateVente => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get dateValidation => dateTime().nullable()();
}
```

#### `abonnements_table.dart`
```dart
class Abonnements extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get venteId => integer().references(Ventes, #id)();
  DateTimeColumn get dateDebut => dateTime()();
  DateTimeColumn get dateFin => dateTime().nullable()();
  RealColumn get montantMensuel => real()();
  // statut : 'actif' | 'suspendu' | 'resilie' | 'en_attente'
  TextColumn get statut => text().withDefault(const Constant('en_attente'))();
  TextColumn get modeReglement => text().nullable()(); // 'cash' | 'mobile_money' | 'virement'
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
```

#### `paiements_table.dart`
```dart
class Paiements extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get abonnementId => integer().references(Abonnements, #id)();
  RealColumn get montant => real()();
  DateTimeColumn get datePaiement => dateTime()();
  TextColumn get mode => text()(); // 'cash' | 'mobile_money' | 'virement' | 'cheque'
  TextColumn get reference => text().nullable()();
  IntColumn get agentId => integer().references(Utilisateurs, #id)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
```

#### `installations_table.dart`
```dart
class Installations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get venteId => integer().references(Ventes, #id)();
  IntColumn get technicienId => integer().references(Utilisateurs, #id)();
  DateTimeColumn get datePrevue => dateTime()();
  DateTimeColumn get dateReelle => dateTime().nullable()();
  RealColumn get signalPct => real().nullable()();
  RealColumn get azimut => real().nullable()();
  RealColumn get elevation => real().nullable()();
  RealColumn get longueurCable => real().nullable()();
  TextColumn get photosPaths => text().nullable()(); // JSON array de chemins
  TextColumn get rapportPath => text().nullable()();
  BoolColumn get checklistComplete => boolean().withDefault(const Constant(false))();
  // statut : 'planifie' | 'en_cours' | 'termine' | 'eche'
  TextColumn get statut => text().withDefault(const Constant('planifie'))();
  TextColumn get signatureClientPath => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
```

#### `tickets_depannage_table.dart`
```dart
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
```

#### `reparations_table.dart`
```dart
class Reparations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get decodeurId => integer().references(Decodeurs, #id)();
  IntColumn get clientId => integer().references(Clients, #id)();
  TextColumn get defautConstate => text()();
  BoolColumn get sousGarantie => boolean()();
  // statut : 'recu' | 'diagnostique' | 'attente_pieces' | 'repare' | 'restitue' | 'irreparable'
  TextColumn get statut => text().withDefault(const Constant('recu'))();
  TextColumn get notesInterne => text().nullable()();
  TextColumn get bordereauPath => text().nullable()();
  DateTimeColumn get dateReception => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get dateRestitution => dateTime().nullable()();
}
```

#### `devis_table.dart`
```dart
class Devis extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get reparationId => integer().references(Reparations, #id)();
  RealColumn get montantHt => real()();
  RealColumn get montantTtc => real()();
  TextColumn get lignes => text()(); // JSON : [{description, qte, prixUnit}]
  // statut : 'en_attente' | 'valide' | 'refuse'
  TextColumn get statutValidation => text().withDefault(const Constant('en_attente'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
```

#### `utilisateurs_table.dart`
```dart
class Utilisateurs extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nom => text()();
  TextColumn get prenom => text()();
  TextColumn get login => text().unique()();
  TextColumn get motDePasseHash => text()();
  // role : 'admin' | 'responsable' | 'agent' | 'technicien'
  TextColumn get role => text()();
  BoolColumn get actif => boolean().withDefault(const Constant(true))();
  DateTimeColumn get derniereConnexion => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
```

#### `audit_logs_table.dart`
```dart
class AuditLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get utilisateurId => integer().nullable().references(Utilisateurs, #id)();
  TextColumn get action => text()();       // 'CREATE' | 'UPDATE' | 'DELETE' | 'LOGIN'
  TextColumn get entite => text()();       // 'client' | 'vente' | etc.
  IntColumn get entiteId => integer().nullable()();
  TextColumn get details => text().nullable()(); // JSON des changements
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
```

### `lib/data/database/app_database.dart`
```dart
// Fichier drift principal
// @DriftDatabase(tables: [Clients, Decodeurs, Formules, Ventes, Abonnements,
//   Paiements, Installations, TicketsDepannage, Reparations, Devis,
//   Utilisateurs, AuditLogs])
// schemaVersion: 1
// Migration initiale : crée toutes les tables + insère l'admin par défaut
//   login: 'admin', mdp hash bcrypt de 'Admin@2025'
//   + 3 formules Canal+ de démo
```

---

## ÉTAPE 5 — Authentification

### `lib/presentation/auth/login_screen.dart`

**Design de la page de connexion :**
- Fond avec le gradient sombre Canal+ (`gradientDark`)
- Logo Canal+ centré en haut (SVG ou Text stylisé avec le rouge signature)
- Carte blanche arrondie (radius 24) en bas de l'écran, prenant ~60% de la hauteur
- Titre "Connexion" en gras Inter
- Sous-titre "Canal+ Manager" en rouge Canal+
- Champ "Identifiant" avec icône PersonOutline
- Champ "Mot de passe" avec icône LockOutline + toggle visibilité
- Bouton "Se connecter" pleine largeur (primary)
- Version de l'application en bas (v1.0.0)
- Animation d'apparition : les éléments glissent vers le haut (flutter_animate)

**Logique :**
```dart
// Provider AuthProvider avec Riverpod
// 1. Hash du mdp saisi (SHA-256)
// 2. Vérification en base SQLite
// 3. Si OK → stockage JWT-like dans flutter_secure_storage
// 4. Navigation vers /dashboard
// 5. Après 5 erreurs consécutives → blocage 30 secondes avec compte à rebours
```

### `lib/core/router/app_router.dart`
```dart
// go_router avec :
// - redirect global : si non connecté → /login
// - ShellRoute pour la navigation principale (sidebar/bottom nav)
// - Transitions personnalisées : FadeTransition entre les pages principales
//   SlideTransition (droite→gauche) pour les sous-pages
// - errorBuilder : page 404 personnalisée avec design Canal+
```

---

## ÉTAPE 6 — Shell de Navigation

### `lib/presentation/shell/app_shell.dart`

**Sur Desktop (>900px) — Sidebar**
```dart
// Sidebar fixe 256px à gauche, fond canalBlack
// Header : logo Canal+ + nom de l'application en blanc
// User card : avatar coloré avec initiales, nom, rôle (badge coloré)
// Items de navigation avec icônes et labels blancs
// Item actif : fond rouge Canal+ 20% + texte blanc + barre rouge 3px à gauche
// Item hover : fond blanc 8%
// Section séparée en bas : Paramètres + Déconnexion
// Indicateur de synchronisation (si option activée)
```

**Sur Mobile (<600px) — Bottom Navigation Bar**
```dart
// 5 onglets : Dashboard, Clients, Ventes, Tickets, Plus
// "Plus" ouvre un bottom sheet avec les autres sections
// Icônes 24px, labels 11px
// Indicateur actif : pastille rouge sous l'icône
// Fond blanc avec légère ombre vers le haut
```

---

## ✅ Critères de Validation Phase 1

- [ ] `flutter build apk --debug` → succès sans erreur
- [ ] `flutter build windows` → succès sans erreur
- [ ] Toutes les tables créées et accessibles via drift
- [ ] Login avec admin/Admin@2025 fonctionne
- [ ] Navigation entre toutes les routes sans erreur
- [ ] Thème Canal+ appliqué sur toute l'application
- [ ] Shimmer visible pendant le chargement initial
- [ ] Session persistée après fermeture/réouverture
