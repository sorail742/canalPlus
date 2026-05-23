# 🛰️ PHASE 3 — MODULE INSTALLATIONS

> **Prérequis** : Module Ventes terminé. Une installation est liée à une vente validée.
> **Spécificité** : Ce module implique des photos terrain, une checklist technique et une signature électronique.

---

## 🎯 Fonctionnalités à Implémenter

1. Planning des installations (vue calendrier)
2. Création et assignation d'un ordre d'installation
3. Checklist technique interactive sur le terrain
4. Saisie des mesures techniques (signal, azimut, élévation)
5. Capture photos du matériel installé
6. Signature électronique du client
7. Génération et archivage du rapport PDF (non modifiable après signature)

---

## ÉCRAN 1 — Planning Techniciens

### `lib/presentation/installations/planning_screen.dart`

**Design :**
- Vue calendrier mensuel en haut (table_calendar) avec pastilles rouges sur les jours avec installations
- Vue liste des installations du jour sélectionné en bas
- Sélecteur technicien (si role = responsable/admin) : dropdown avec avatars
- Bouton "Nouvelle installation" (FAB rouge)

**Carte Installation dans le planning :**
```
┌─────────────────────────────────────────────────────┐
│ 09:30  │  👤 Nom Client — Adresse courte             │
│        │  Tech: Prénom Technicien   [Planifié ●]     │
└─────────────────────────────────────────────────────┘
```
- Code couleur par statut : Planifié (bleu) / En cours (orange) / Terminé (vert) / Éché (gris)
- Tap → ouvre le détail de l'installation

---

## ÉCRAN 2 — Créer un Ordre d'Installation

### `lib/presentation/installations/new_installation_screen.dart`

```dart
// Formulaire de création :
//
// Section "Vente liée"
// - Sélecteur de vente validée (recherche par nom client)
//   → Carte récap client + formule + décodeur affichée
//
// Section "Planification"
// - Technicien assigné* : dropdown avec avatars des techniciens disponibles
// - Date prévue* : DatePicker (pas de dimanche possible)
// - Heure d'arrivée* : TimePicker (horaires 07:00 - 18:00)
//
// Section "Localisation"
// - Adresse d'installation (pré-remplie depuis le client, modifiable)
// - Notes pour le technicien : TextArea
//
// Bouton "Créer l'ordre d'installation" → navigue vers le détail
```

---

## ÉCRAN 3 — Rapport d'Installation (Vue Technicien)

### `lib/presentation/installations/installation_rapport_screen.dart`

> **C'est l'écran le plus important de ce module. Il doit être ergonomique pour une utilisation terrain (mobile uniquement, gros doigts, mauvaise luminosité).**

**Design spécifique terrain :**
- Fond légèrement plus sombre (#F4F5F7)
- Boutons très grands (minimum 56px de hauteur)
- Textes plus grands (16px minimum)
- Contraste élevé sur tous les éléments

### Section 1 — Informations de l'Installation
```
Carte avec :
- Nom client + téléphone (cliquable → appel direct)
- Adresse d'installation
- Formule souscrite
- N° série décodeur
```

### Section 2 — Mesures Techniques
```dart
// Champs numériques avec clavier numérique forcé :
// - Qualité du signal (%) : slider 0→100 + affichage numérique
//   → < 65% : fond rouge + message "⚠️ Signal insuffisant — Installation bloquée"
//   → 65-80% : fond orange + "Signal acceptable"
//   → > 80% : fond vert + "Signal excellent"
// - Azimut (°) : TextField 0-360
// - Élévation (°) : TextField 0-90
// - Longueur câble (m) : TextField numérique
//
// Affichage live de la qualité avec indicateur visuel (jauge animée)
```

### Section 3 — Checklist Technique
```dart
// Widget ChecklistItem pour chaque point :
// ┌────────────────────────────────────────────────┐
// │ ○ / ✓  Orientation parabole correcte           │
// │ ○ / ✓  Niveau du signal ≥ 65%                  │
// │ ○ / ✓  Test son fonctionnel                    │
// │ ○ / ✓  Test image fonctionnel                  │
// │ ○ / ✓  Activation de la carte effectuée        │
// │ ○ / ✓  Test internet (si décodeur connecté)    │
// │ ○ / ✓  Câblage proprement fixé                 │
// │ ○ / ✓  Remise notice au client                 │
// └────────────────────────────────────────────────┘
//
// Chaque item : grande zone de tap (min 56px)
// Coché → icône check vert animé (flutter_animate bounceIn)
// Barre de progression en haut : X/8 points complétés
// Si signal < 65% → item "Niveau du signal" marqué automatiquement KO (rouge)
//   et bloqué (ne peut pas être coché manuellement)
```

### Section 4 — Photos du Chantier
```dart
// Grille 2 colonnes de zones de capture photo
// Libellés fixes : "Parabole", "Décodeur", "Câblage", "Vue générale"
// + Bouton "Ajouter une photo" (jusqu'à 8 photos max)
//
// Chaque zone :
//   - Vide : icône appareil photo + label, fond gris pointillé
//   - Remplie : miniature image avec icône corbeille en overlay
// Image_picker : appareil photo uniquement (terrain)
// Compression automatique : qualité 80%, max 1920px
```

### Section 5 — Signature Électronique du Client
```dart
// Widget de signature :
// - Canvas blanc avec bordure pointillée grise
// - Label "Signature du client" au dessus
// - Package `signature` : SignatureController
// - Bouton "Effacer" si besoin
// - Nom du client sous le canvas (pré-rempli)
// - Date et heure automatiques (non modifiables, en gris)
//
// Une fois signée :
// - Canvas verrouillé (plus possible de modifier)
// - Indicateur vert "Signature capturée ✓"
```

### Section 6 — Validation Finale
```dart
// Bouton "Clôturer l'installation" (primary, pleine largeur)
// Vérifications bloquantes avant cloture :
//   1. Checklist 100% complète ? → sinon, scroll auto vers checklist + message
//   2. Signal >= 65% ? → sinon dialog "Signal insuffisant — Impossible de clôturer"
//   3. Au moins 1 photo ? → sinon message d'avertissement
//   4. Signature capturée ? → sinon message d'avertissement
//
// Si tout OK → dialog de confirmation avec résumé
//   → Génère le PDF rapport
//   → Archive en base (chemin local)
//   → Statut installation → 'termine'
//   → Impossible de modifier après cet instant (UI en read-only)
```

---

## ÉCRAN 4 — Consultation du Rapport (Read-Only)

```dart
// Affichage du rapport archivé (PDF ou reconstruction depuis les données)
// Bandeau "RAPPORT SIGNÉ — Non modifiable" en haut
// Bouton de téléchargement/partage du PDF
// Date et heure de signature affichées
```

---

## 📄 Génération PDF — Rapport d'Installation

### `lib/core/pdf/rapport_installation_pdf.dart`

```
PAGE 1 — EN-TÊTE + INFOS GÉNÉRALES
╔══════════════════════════════════════════════════════╗
║ [LOGO] CANAL+ MANAGER      RAPPORT D'INSTALLATION   ║
║                              N° INST-2025-XXX        ║
║                              JJ/MM/AAAA HH:MM        ║
╠══════════════════════════════════════════════════════╣
║ CLIENT                     │ TECHNICIEN              ║
║ Nom Prénom                 │ Prénom Nom              ║
║ Téléphone                  │ ID Technicien           ║
║ Adresse                    │                         ║
╠══════════════════════════════════════════════════════╣
║ DÉCODEUR           │ FORMULE                         ║
║ Modèle / N° Série  │ Nom formule                     ║
╠══════════════════════════════════════════════════════╣
║ MESURES TECHNIQUES                                   ║
║ Signal : XX%  │  Azimut : XX°  │  Élévation : XX°   ║
║ Longueur câble : XXm                                 ║
╠══════════════════════════════════════════════════════╣
║ CHECKLIST (✓ = Conforme, ✗ = Non conforme)          ║
║ ✓ Orientation parabole     ✓ Test son               ║
║ ✓ Signal ≥ 65%             ✓ Test image             ║
║ ✓ Activation carte         ✓ Test internet          ║
╠══════════════════════════════════════════════════════╣
║ PHOTOS (miniatures 2x2)                              ║
╠══════════════════════════════════════════════════════╣
║ Signature Technicien    │ Signature Client           ║
║ ___________________     │ [IMAGE SIGNATURE]          ║
║ Prénom Nom              │ Nom Client                 ║
║ JJ/MM/AAAA HH:MM        │ JJ/MM/AAAA HH:MM          ║
╚══════════════════════════════════════════════════════╝
```

---

## ✅ Critères de Validation Module Installations

- [ ] Impossible de clôturer si signal < 65% (testé avec valeur 64%)
- [ ] Impossible de clôturer si checklist incomplète
- [ ] PDF rapport généré et lisible
- [ ] Signature affichée dans le PDF
- [ ] Photos incluses dans le PDF (miniatures)
- [ ] Rapport archivé en base avec chemin local stable
- [ ] Après clôture : tous les champs en read-only
- [ ] Calendrier montre les installations par technicien et par date
- [ ] Notification technicien la veille de son installation
