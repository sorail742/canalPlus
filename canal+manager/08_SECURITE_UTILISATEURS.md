# 🔐 PHASE 5B — SÉCURITÉ, UTILISATEURS & PARAMÈTRES

---

## MODULE GESTION DES UTILISATEURS

### `lib/presentation/settings/users_screen.dart`
*(Accessible Admin uniquement)*

**Liste des utilisateurs :**
```
┌──────────────────────────────────────────────────────┐
│ [Avatar]  Prénom NOM          [ADMIN badge rouge]    │
│           @login               Dernière connexion:   │
│           ✅ Actif             JJ/MM/AAAA HH:MM      │
└──────────────────────────────────────────────────────┘
```
- Badge rôle coloré : Admin (rouge) / Responsable (violet) / Agent (bleu) / Technicien (vert)
- Toggle actif/inactif directement sur la carte
- Bouton "Nouvel utilisateur" → form modal

### Form Modal — Créer/Modifier Utilisateur
```dart
// Champs :
// - Prénom + Nom
// - Login (unique, validation en temps réel)
// - Rôle : segmented button
// - Mot de passe (création seulement) : min 8 chars, 1 majuscule, 1 chiffre
//   → Indicateur de force du mot de passe (barre colorée 3 niveaux)
// - Confirmation mot de passe
// Admin peut réinitialiser le mot de passe de n'importe quel utilisateur
```

---

## MODULE PARAMÈTRES AGENCE

### `lib/presentation/settings/agency_settings_screen.dart`

```dart
// Sections :

// 1. Informations Agence
//    - Nom de l'agence
//    - Adresse complète
//    - Téléphone
//    - Logo (image_picker → utilisé dans les PDFs)

// 2. Catalogue Formules (CRUD)
//    Liste des formules Canal+ avec :
//    - Nom, prix mensuel, description, liste des chaînes
//    - Toggle actif/inactif
//    - Bouton modifier → inline editing
//    - Bouton supprimer (soft delete si formule utilisée)

// 3. Gestion du Stock Initial
//    - Seuil d'alerte stock (défaut: 5 unités)
//    - Import CSV décodeurs (nom colonnes : numero_serie, modele)

// 4. Notifications
//    - Toggle : alertes paiements J-7 activées
//    - Toggle : alertes impayés activées
//    - Toggle : alertes tickets 48h activées
//    - Heure d'envoi des notifications quotidiennes (défaut: 08:00)

// 5. Sauvegarde & Sécurité
//    - Bouton "Exporter la base de données" → fichier .db chiffré
//    - Délai verrouillage auto : 5min / 10min / 30min / Jamais
//    - Bouton "Changer mon mot de passe"
//    - Bouton "Purger les logs > 6 mois" (admin)
```

---

## SÉCURITÉ — Verrouillage & Session

### `lib/core/security/session_manager.dart`

```dart
// Gestion de la session :
// - Stockage du token dans flutter_secure_storage (AES-256 côté OS)
// - Token format : base64(userId:role:timestamp:signature)
// - Vérification du token à chaque navigation
//
// Verrouillage automatique :
// - Timer réinitialisé à chaque interaction utilisateur
// - À expiration → overlay de verrouillage sur toute l'app
//   (écran de re-saisie du mot de passe, pas de retour au login)
// - L'overlay est un Stack en dessous du Navigator → impossible de bypass
//
// Blocage après 5 tentatives échouées :
// - Compteur en secure_storage (survive aux relances)
// - Blocage 30 secondes avec compte à rebours visible
// - Message : "Compte temporairement bloqué — Réessayez dans X secondes"
```

---

## JOURNAL D'AUDIT

### `lib/presentation/settings/audit_log_screen.dart`

```dart
// Accessible Admin et Responsable uniquement
//
// Liste des entrées de log avec :
// - Date/heure
// - Utilisateur (nom + rôle)
// - Action : CREATE / UPDATE / DELETE / LOGIN / EXPORT
// - Entité et ID concernés
// - Détails (diff des changements si UPDATE)
//
// Filtres : par utilisateur, par action, par entité, par période
// Export CSV des logs pour audit externe
//
// Design : table dense avec alternance de couleur de lignes
// Actions sensibles (DELETE, LOGIN_FAILED) en rouge léger
```

---

## ÉCRAN DE VERROUILLAGE

### `lib/presentation/auth/lock_screen.dart`

```dart
// Design premium :
// - Fond avec gradient sombre Canal+ (comme le login)
// - Avatar de l'utilisateur connecté + son nom + rôle
// - Message : "Session verrouillée"
// - Sous-titre : "Saisissez votre mot de passe pour continuer"
// - Champ mot de passe centré
// - Bouton "Déverrouiller"
// - Bouton "Se déconnecter" (plus petit, en bas, en gris)
// - Animation : le contenu derrière est flou (BackdropFilter)
```

---

## SPLASHSCREEN & ONBOARDING

### `lib/presentation/splash/splash_screen.dart`

```dart
// Design :
// - Fond noir Canal+ (canalBlack)
// - Logo Canal+ animé qui apparaît au centre (scale + fade, 600ms)
// - Sous-titre "Manager" qui glisse vers le haut
// - Barre de progression rouge en bas (1.5s)
// - Transitions vers :
//   → /login si non connecté
//   → /dashboard si session valide
//   → /lock si session expirée

// Lors du premier lancement UNIQUEMENT :
// 3 écrans d'onboarding avec illustrations SVG :
//   1. "Gérez vos ventes Canal+ en un clic"
//   2. "Suivez chaque abonnement, paiement et intervention"
//   3. "Disponible hors ligne, toujours avec vous"
// Indicateurs de pagination (dots)
// Bouton "Commencer" sur le dernier écran
```

---

## ✅ Critères de Validation Sécurité

- [ ] Session persistée après fermeture de l'app
- [ ] Verrouillage automatique après le délai configuré
- [ ] Blocage 30s après 5 tentatives (persisté même après redémarrage)
- [ ] Chaque action sensible crée une entrée dans audit_logs
- [ ] Rôles respectés : technicien ne peut pas accéder aux rapports financiers
- [ ] Export de la base de données fonctionne et produit un fichier lisible
- [ ] Changement de mot de passe fonctionnel avec validation des règles
