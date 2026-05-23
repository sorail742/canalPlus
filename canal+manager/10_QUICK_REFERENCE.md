# ⚡ QUICK REFERENCE — Agent IA, lis ceci à chaque session

> Ce fichier est ton anti-oubli. Avant de générer du code, vérifie chaque point.

---

## 🎨 Rappel Design System (5 règles d'or)

| Règle | ✅ Correct | ❌ Interdit |
|-------|-----------|------------|
| Couleur primaire | `Color(0xFFE4002B)` Canal+ Rouge | `Colors.red`, `Colors.blue` |
| Font | `GoogleFonts.inter(...)` | `TextStyle()` sans font spec |
| Card | `radius: 16, shadow: shadowCard` | `Card()` par défaut elevation |
| Bouton | `height: 52, radius: 12` | Taille par défaut Material |
| État vide | `EmptyStateWidget` avec CTA | Retourner `Container()` |

---

## 🗄️ Rappel Tables SQLite

| Table | Clé | Status possibles |
|-------|-----|-----------------|
| ventes | id | `en_attente` `validee` `annulee` |
| abonnements | id | `en_attente` `actif` `suspendu` `resilie` |
| installations | id | `planifie` `en_cours` `termine` `eche` |
| tickets_depannage | id | `ouvert` `en_cours` `escalade` `resolu` `ferme` |
| reparations | id | `recu` `diagnostique` `attente_pieces` `repare` `restitue` `irreparable` |
| decodeurs | id | `stock` `vendu` `sav` `hors_service` |
| devis | id | `en_attente` `valide` `refuse` |

---

## 🚫 Règles Métier BLOQUANTES (ne jamais les contourner)

1. **Vente** → Impossible de valider sans CNI + justificatif domicile en base
2. **Installation** → Impossible de clôturer si signal < 65% ou checklist incomplète
3. **Abonnement** → Suspension automatique à J+15 d'impayé
4. **Réparation hors garantie** → Impossible de marquer "Réparé" sans devis validé
5. **Garantie** → date_achat + 24 mois (le jour exact est INCLUS dans la garantie)
6. **Rapport installation** → Non modifiable après signature (champs read-only, PDF archivé)
7. **Ticket** → Escalade automatique à 48h (statut + notification responsable)

---

## 📁 Localisation des Fichiers PDF Générés

```dart
// Utiliser path_provider pour le répertoire local (hors ligne, persistant)
final dir = await getApplicationDocumentsDirectory();
final path = '${dir.path}/canal_plus/pdfs/${type}_${id}_${timestamp}.pdf';
// Stocker ce chemin dans la colonne *_path de la table correspondante
```

---

## 🔔 Notifications — IDs réservés

```dart
// Pour éviter les conflits de notifications :
const notifPaiementJ7  = 1000; // + abonnementId
const notifPaiementJ1  = 2000; // + abonnementId
const notifImpayeJ3    = 3000; // + abonnementId
const notifTicket48h   = 4000; // + ticketId
const notifPiecesSAV   = 5000; // + reparationId
const notifNonRecupere = 6000; // + reparationId
```

---

## 🏗️ Pattern Riverpod Standard

```dart
// Pour CHAQUE module, créer ce trio :
// 1. Repository interface (domain/repositories/)
// 2. Repository implémentation (data/repositories/)
// 3. Provider AsyncNotifier (presentation/providers/)

// Template provider :
@riverpod
class XxxNotifier extends _$XxxNotifier {
  @override
  Future<List<XxxItem>> build() async {
    return ref.watch(xxxRepositoryProvider).getAll();
  }
  
  Future<void> create(CreateXxxDto dto) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(xxxRepositoryProvider).create(dto);
      return ref.read(xxxRepositoryProvider).getAll();
    });
  }
}
```

---

## 🌐 Responsive Helper

```dart
// À utiliser dans tous les écrans :
bool get isMobile => MediaQuery.of(context).size.width < 600;
bool get isTablet => MediaQuery.of(context).size.width < 1200;
bool get isDesktop => MediaQuery.of(context).size.width >= 1200;

// Layout builder recommandé :
LayoutBuilder(builder: (context, constraints) {
  if (constraints.maxWidth < 600) return _buildMobileLayout();
  if (constraints.maxWidth < 1200) return _buildTabletLayout();
  return _buildDesktopLayout();
})
```

---

## 📋 Ordre de Lecture des Prompts

```
1. 00_PROJECT_OVERVIEW.md          ← TOUJOURS EN PREMIER
2. 01_PHASE1_INFRASTRUCTURE.md     ← Fondations
3. 02_MODULE_VENTES.md             ← Phase 2A
4. 03_MODULE_ABONNEMENTS.md        ← Phase 2B
5. 04_MODULE_INSTALLATIONS.md      ← Phase 3
6. 05_MODULE_DEPANNAGE.md          ← Phase 4A
7. 06_MODULE_REPARATIONS.md        ← Phase 4B
8. 07_DASHBOARD_RAPPORTS.md        ← Phase 5A
9. 08_SECURITE_UTILISATEURS.md     ← Phase 5B
10. 09_TESTS_DEPLOIEMENT.md        ← Phase 5C
```

---

## ✅ Avant de Soumettre du Code, Vérifie :

- [ ] `dart analyze` → 0 erreur
- [ ] Tous les `String` de statut utilisent les valeurs exactes du tableau ci-dessus
- [ ] Tous les écrans ont : loading shimmer + empty state + error state
- [ ] Tous les formulaires ont une validation côté UI ET côté repository
- [ ] Les règles métier bloquantes sont dans les use cases, PAS dans les widgets
- [ ] Chaque action utilisateur crée une entrée `audit_logs`
- [ ] Les PDF sont archivés avec un chemin stocké en base
