# 🎯 CANAL+ MANAGER — MASTER OVERVIEW PROMPT

> **Lis ce fichier EN PREMIER avant tout autre prompt. Il définit le contexte global, les règles de design et les conventions que tu dois respecter dans CHAQUE fichier que tu crées.**

---

## 📋 Contexte du Projet

Tu vas implémenter **Canal+ Manager**, une application Flutter complète de gestion commerciale et technique pour les activités Canal+. L'application gère le cycle complet : **Vente → Abonnement → Installation → Dépannage → Réparation**.

### Technologie
| Élément | Choix |
|---|---|
| Framework | Flutter 3.x (Android, iOS, Windows, macOS, Linux) |
| Langage | Dart 3.x (null safety strict) |
| Base de données | SQLite via `drift` (ORM type-safe) |
| État | Riverpod 2 |
| Navigation | go_router 12.x |
| PDF | dart_pdf + printing |
| Signature | package `signature` |
| Notifications | flutter_local_notifications |
| Stockage sécurisé | flutter_secure_storage |

---

## 🎨 RÈGLES DE DESIGN PREMIUM — NON NÉGOCIABLES

> **CRITIQUE : L'application doit avoir un design de niveau professionnel haut de gamme, digne d'une application Canal+ officielle. Pas de Material 3 générique "par défaut". Chaque écran doit être pensé, soigné, distinctif.**

### Palette de Couleurs

```dart
// Fichier : lib/core/theme/app_colors.dart

class AppColors {
  // Primaires Canal+
  static const canalRed     = Color(0xFFE4002B);   // Rouge signature
  static const canalRedDark = Color(0xFFB5001F);   // Rouge foncé (hover/pressed)
  static const canalBlack   = Color(0xFF0A0A0A);   // Noir profond
  
  // Neutres premium
  static const surface      = Color(0xFFF8F9FB);   // Fond app
  static const surfaceCard  = Color(0xFFFFFFFF);   // Fond cartes
  static const border       = Color(0xFFE8ECF0);   // Bordures subtiles
  static const divider      = Color(0xFFF0F2F5);   // Séparateurs
  
  // Texte
  static const textPrimary   = Color(0xFF0D1117);  // Titre principal
  static const textSecondary = Color(0xFF6B7280);  // Sous-titres
  static const textTertiary  = Color(0xFF9CA3AF);  // Placeholders
  
  // États sémantiques
  static const success      = Color(0xFF10B981);   // Vert succès
  static const successLight = Color(0xFFD1FAE5);   // Vert fond badge
  static const warning      = Color(0xFFF59E0B);   // Orange alerte
  static const warningLight = Color(0xFFFEF3C7);   // Orange fond badge
  static const error        = Color(0xFFEF4444);   // Rouge erreur
  static const errorLight   = Color(0xFFFEE2E2);   // Rouge fond badge
  static const info         = Color(0xFF3B82F6);   // Bleu info
  static const infoLight    = Color(0xFFDBEAFE);   // Bleu fond badge
  
  // Gradients
  static const gradientRed = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFE4002B), Color(0xFF8B0016)],
  );
  static const gradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A1A2E), Color(0xFF0A0A0A)],
  );
}
```

### Typographie

```dart
// Utilise Google Fonts — package google_fonts
// Font principale : Inter (lisibilité UI)
// Font chiffres/KPIs : JetBrains Mono ou Roboto Mono

class AppTextStyles {
  static final displayLarge = GoogleFonts.inter(
    fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -0.5,
    color: AppColors.textPrimary,
  );
  static final displayMedium = GoogleFonts.inter(
    fontSize: 24, fontWeight: FontWeight.w700, letterSpacing: -0.3,
    color: AppColors.textPrimary,
  );
  static final headlineLarge = GoogleFonts.inter(
    fontSize: 20, fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );
  static final headlineMedium = GoogleFonts.inter(
    fontSize: 18, fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );
  static final titleLarge = GoogleFonts.inter(
    fontSize: 16, fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );
  static final bodyLarge = GoogleFonts.inter(
    fontSize: 15, fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );
  static final bodyMedium = GoogleFonts.inter(
    fontSize: 14, fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );
  static final labelLarge = GoogleFonts.inter(
    fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.1,
  );
  static final kpiNumber = GoogleFonts.jetBrainsMono(
    fontSize: 28, fontWeight: FontWeight.w700, letterSpacing: -1,
    color: AppColors.textPrimary,
  );
}
```

### Composants UI Signature

#### AppCard — Carte standard
```dart
// Toutes les cartes de l'app suivent ce style :
// - Fond blanc
// - Border radius : 16px
// - Ombre : BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 16, offset: Offset(0, 4))
// - Padding interne : 20px
// - Bordure optionnelle : Border.all(color: AppColors.border, width: 1)
```

#### AppButton — Bouton principal
```dart
// Primary : fond rouge Canal+, texte blanc, radius 12px, height 52px
// Secondary : fond blanc, bordure rouge, texte rouge
// Danger : fond rouge erreur
// Ghost : fond transparent, texte primary
// Tous les boutons ont une animation de pressed (scale 0.98)
```

#### StatusBadge — Badge de statut
```dart
// Petites pilules de couleur :
// background: couleurLight, texte: couleur foncée, radius: 20px, padding: 4x10
// Ex: statut "Actif" → fond vert clair, texte vert foncé
```

#### AppTextField — Champ de saisie
```dart
// Label flottant, bord arrondi 12px
// Focus : bordure rouge Canal+
// Erreur : bordure rouge erreur + message sous le champ
// Icône prefixe systématique
```

---

## 🏗️ Architecture des Fichiers

```
lib/
├── core/
│   ├── theme/
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   ├── app_theme.dart
│   │   └── app_dimensions.dart
│   ├── constants/
│   │   └── app_constants.dart
│   ├── utils/
│   │   ├── date_formatter.dart
│   │   ├── currency_formatter.dart
│   │   └── validators.dart
│   └── widgets/
│       ├── app_card.dart
│       ├── app_button.dart
│       ├── app_text_field.dart
│       ├── status_badge.dart
│       ├── app_avatar.dart
│       ├── empty_state_widget.dart
│       ├── loading_shimmer.dart
│       └── confirmation_dialog.dart
├── data/
│   ├── database/
│   │   ├── app_database.dart        (drift)
│   │   ├── app_database.g.dart
│   │   └── tables/
│   │       ├── clients_table.dart
│   │       ├── decodeurs_table.dart
│   │       ├── ventes_table.dart
│   │       ├── abonnements_table.dart
│   │       ├── paiements_table.dart
│   │       ├── installations_table.dart
│   │       ├── tickets_table.dart
│   │       ├── reparations_table.dart
│   │       ├── formules_table.dart
│   │       ├── utilisateurs_table.dart
│   │       └── audit_logs_table.dart
│   ├── repositories/
│   │   ├── client_repository.dart
│   │   ├── vente_repository.dart
│   │   ├── abonnement_repository.dart
│   │   ├── installation_repository.dart
│   │   ├── ticket_repository.dart
│   │   └── reparation_repository.dart
│   └── models/
│       └── [entities dart]
├── domain/
│   ├── entities/
│   ├── usecases/
│   └── repositories/ (interfaces)
├── presentation/
│   ├── auth/
│   ├── dashboard/
│   ├── clients/
│   ├── ventes/
│   ├── abonnements/
│   ├── installations/
│   ├── depannage/
│   ├── reparations/
│   ├── rapports/
│   └── settings/
└── main.dart
```

---

## 📐 Layout Responsive

```dart
// Breakpoints
class AppBreakpoints {
  static const mobile  = 600.0;   // < 600px → mobile layout
  static const tablet  = 900.0;   // 600-900 → tablet
  static const desktop = 1200.0;  // > 1200 → desktop full
}

// Sur desktop : NavigationRail ou Sidebar fixe à gauche (240px)
// Sur mobile  : BottomNavigationBar (5 onglets max)
// Sur tablet  : NavigationRail compact (icônes + labels)
```

---

## ⚙️ Conventions de Code

1. **Null safety strict** — Aucun `!` sans justification commentée
2. **Riverpod** — Tous les providers annotés avec `@riverpod`
3. **drift** — Toutes les requêtes DB passent par des DAOs typés
4. **Nommage** — PascalCase classes, camelCase variables, snake_case fichiers
5. **Commentaires** — Chaque classe publique et méthode complexe documentée
6. **Imports** — Organisés : dart > flutter > packages > local (avec séparateurs)
7. **Const** — Tout ce qui peut être `const` l'est
8. **Erreurs** — Toutes les erreurs capturées, jamais de `catch (e) {}` vide

---

## 📦 pubspec.yaml — Dépendances complètes

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State management
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5
  
  # Database
  drift: ^2.18.0
  sqflite: ^2.3.3+1
  sqflite_ffi: ^2.3.3        # desktop
  path_provider: ^2.1.3
  path: ^1.9.0
  
  # Navigation
  go_router: ^14.1.4
  
  # PDF
  pdf: ^3.10.8
  printing: ^5.12.0
  
  # Signature
  signature: ^5.4.1
  
  # Image/File
  image_picker: ^1.1.2
  file_picker: ^8.0.3
  
  # Security
  flutter_secure_storage: ^9.0.0
  crypto: ^3.0.3
  
  # Notifications
  flutter_local_notifications: ^17.2.1+2
  timezone: ^0.9.4
  
  # UI / Design
  google_fonts: ^6.2.1
  flutter_animate: ^4.5.0   # animations fluides
  shimmer: ^3.0.0            # loading states
  cached_network_image: ^3.3.1
  fl_chart: ^0.68.0          # graphiques dashboard
  table_calendar: ^3.1.2     # calendrier installations
  
  # Utils
  intl: ^0.19.0
  uuid: ^4.4.0
  freezed_annotation: ^2.4.1
  json_annotation: ^4.9.0
  equatable: ^2.0.5

dev_dependencies:
  build_runner: ^2.4.11
  drift_dev: ^2.18.0
  riverpod_generator: ^2.4.0
  freezed: ^2.5.2
  json_serializable: ^6.8.0
  flutter_lints: ^4.0.0
```

---

## 🔄 Flux de Navigation Principal

```
/ (SplashScreen)
  └── /login
        └── /home (Shell Route — Navigation principale)
              ├── /dashboard
              ├── /clients
              │     ├── /clients/:id
              │     └── /clients/new
              ├── /ventes
              │     ├── /ventes/:id
              │     └── /ventes/new (wizard multi-étapes)
              ├── /abonnements
              │     └── /abonnements/:id
              ├── /installations
              │     └── /installations/:id/rapport
              ├── /depannage
              │     └── /depannage/:id
              ├── /reparations
              │     └── /reparations/:id
              └── /parametres
```

---

## ✅ Checklist Qualité par Écran

Avant de considérer un écran comme terminé, vérifie :
- [ ] Loading state avec shimmer animé
- [ ] Empty state avec illustration et CTA
- [ ] Error state avec message et bouton retry
- [ ] Animations de transition entre écrans (fade + slide)
- [ ] Support responsive mobile/tablet/desktop
- [ ] Tous les champs de formulaire validés
- [ ] Feedback utilisateur sur toute action (SnackBar, dialog)
- [ ] Couleurs et typo conformes au design system
