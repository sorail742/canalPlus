# 💳 PHASE 2B — MODULE ABONNEMENTS

> **Prérequis** : Module Ventes terminé. Un abonnement est toujours lié à une vente validée.

---

## 🎯 Fonctionnalités à Implémenter

1. Liste des abonnements filtrée par statut
2. Fiche abonnement avec calendrier de paiements
3. Enregistrement d'un paiement
4. Changement de formule
5. Suspension et résiliation
6. Alertes automatiques (J-7, J-1, J+3)
7. Tableau de bord financier (MRR, impayés, taux résiliation)

---

## ÉCRAN 1 — Liste des Abonnements

### `lib/presentation/abonnements/abonnements_list_screen.dart`

**Design :**
- Onglets horizontaux en haut : Actifs | En attente | Suspendus | Résiliés
- Barre de recherche par nom client ou référence
- Indicateur de badge rouge sur les onglets si échéances en retard

**Carte Abonnement (AbonnementCard) :**
```
┌─────────────────────────────────────────────────────┐
│  [Avatar]  Nom Prénom Client          [Statut badge] │
│            FORMULE SOUSCRITE                         │
│            XX 000 GNF/mois                          │
│  ────────────────────────────────────────────────── │
│  Prochain paiement : JJ/MM/AAAA    [●] Dans 5 jours │
│  [══════════════════░░░░░░░] 78% payé ce mois       │
└─────────────────────────────────────────────────────┘
```
- Barre de progression du mois en cours
- Si impayé > 15j → carte avec fond rouge très léger + bordure rouge
- Si paiement dans < 7j → badge orange "Bientôt dû"

---

## ÉCRAN 2 — Détail Abonnement

### `lib/presentation/abonnements/abonnement_detail_screen.dart`

**Structure (sections en cartes) :**

### Section Infos principales
```
┌─────────────────────────────────────────────────────┐
│  CLIENT          Nom Prénom                          │
│  FORMULE         Nom formule                         │
│  DÉBUT           JJ/MM/AAAA                         │
│  MONTANT         XX 000 GNF/mois                    │
│  MODE RÈGLEMENT  Mobile Money / Cash                 │
│  STATUT          [● Actif]                          │
└─────────────────────────────────────────────────────┘
```

### Section Calendrier de Paiements
```dart
// Tableau mensuel des paiements attendus vs reçus
// Chaque ligne : Mois | Montant dû | Date paiement | Référence | Statut
// Statuts :
//   ✅ Payé (vert)
//   ⏳ En attente (gris)
//   ⚠️ En retard (orange, si J+1 à J+15)
//   🔴 Impayé (rouge, si > J+15)
// Bouton "Enregistrer paiement" sur les lignes non payées
```

### Section Actions
```dart
// Boutons d'action selon le statut :
// Actif    → [Enregistrer paiement] [Changer formule] [Suspendre] [Résilier]
// Suspendu → [Réactiver] [Résilier]
// Résilié  → [Télécharger courrier résiliation]
```

---

## MODAL — Enregistrement Paiement

### `lib/presentation/abonnements/widgets/paiement_modal.dart`

```dart
// Bottom sheet arrondi (drag handle en haut)
// Titre : "Enregistrer un paiement"
// Sous-titre : Abonnement de Nom Client — Mois concerné
//
// Champs :
// - Montant* : TextField numérique pré-rempli avec montant dû, suffixe "GNF"
// - Date de paiement* : DatePicker (défaut = aujourd'hui)
// - Mode de règlement* : Segmented button (Cash | Mobile Money | Virement | Chèque)
// - Référence : TextField (obligatoire si Mobile Money / Virement)
//
// Bouton "Valider le paiement" (primary pleine largeur)
// Si succès → ferme le modal + SnackBar vert "Paiement enregistré"
// Si doublon (même mois déjà payé) → dialog de confirmation
```

---

## MODAL — Changement de Formule

### `lib/presentation/abonnements/widgets/changement_formule_modal.dart`

```dart
// Titre : "Changement de formule"
// Formule actuelle (affichée, non modifiable) avec prix
// Nouvelle formule : liste des formules actives sélectionnables
//   → Carte sélectionnable avec différence de prix (+/-) affichée en badge
// Date d'effet : "Prochain cycle de facturation" (calculé auto) ou "Immédiat"
// Bouton confirmer
// Règle : changement prend effet au prochain cycle → message explicatif affiché
```

---

## MODAL — Suspension

```dart
// Champs :
// - Motif de suspension* : dropdown (Demande client / Impayé / Voyage / Autre)
// - Durée prévue : DatePicker "Reprise prévue le..."
// - Notes internes : TextArea
// Reprise automatique : si date de reprise définie → notification schedulée
// Règle : statut passe à 'suspendu', abonnement n'est plus comptabilisé dans le MRR
```

---

## MODAL — Résiliation

```dart
// Titre : "Résiliation d'abonnement" avec icône warning rouge
// Champs :
// - Motif* : dropdown (Déménagement / Prix / Concurrent / Décès / Autre)
// - Précisions : TextArea
// - Preuve envoi : image_picker (photo lettre recommandée ou capture email)
// - Date d'effet : DatePicker
// Calcul frais : si résiliation anticipée → frais affichés automatiquement
// Bouton "Confirmer la résiliation" (rouge, avec confirmation dialog)
// Génération automatique courrier de résiliation PDF
```

---

## SYSTÈME D'ALERTES

### `lib/core/notifications/abonnement_alerts.dart`

```dart
// Scheduler à lancer au démarrage de l'app ET chaque matin à 8h00
// Scanne tous les abonnements actifs :

// J-7 avant échéance :
//   → Notification locale : "Paiement dû dans 7 jours — Nom Client"
//   → Badge sur l'icône de navigation Abonnements

// J-1 avant échéance :
//   → Notification locale urgente : "Paiement dû demain — Nom Client"

// J+3 après échéance (impayé) :
//   → Notification : "Paiement en retard — Nom Client — 3 jours"

// J+15 après échéance :
//   → Action automatique : statut abonnement → 'suspendu'
//   → Notification : "Abonnement suspendu automatiquement — Nom Client"
//   → Entrée audit_log créée

// Toutes les notifications sont cliquables → ouvrent la fiche abonnement
```

---

## TABLEAU DE BORD FINANCIER

### `lib/presentation/abonnements/financial_dashboard_screen.dart`

**KPI Cards (première ligne) :**
```
┌──────────────┐ ┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│   MRR        │ │  Abonnements │ │   Impayés    │ │  Résiliations│
│  XX 000 GNF  │ │  Actifs: XXX │ │   XX (X%)    │ │  Ce mois: XX │
│  +X% vs N-1  │ │              │ │              │ │              │
└──────────────┘ └──────────────┘ └──────────────┘ └──────────────┘
```

**Graphiques (fl_chart) :**
```dart
// Graphique 1 : LineChart
//   MRR des 12 derniers mois
//   Ligne rouge Canal+ avec zone de remplissage rouge transparent

// Graphique 2 : BarChart
//   Paiements reçus vs attendus par mois (6 derniers mois)
//   Barres rouges (reçus) vs barres grises (attendus)

// Graphique 3 : PieChart
//   Répartition par formule (% abonnés par formule)
//   Couleurs de la palette Canal+

// Graphique 4 : BarChart horizontal
//   Top 5 agents par montant collecté ce mois
```

---

## 🔧 Repository & Providers

```dart
abstract class IAbonnementRepository {
  Future<List<AbonnementWithDetails>> getAll({AbonnementFilter? filter});
  Stream<List<AbonnementWithDetails>> watchAll({AbonnementFilter? filter});
  Future<void> enregistrerPaiement(CreatePaiementDto dto);
  Future<void> changerFormule(int abonnementId, int nouvelleFormuleId, DateTime dateEffet);
  Future<void> suspendre(int id, SuspensionDto dto);
  Future<void> resilier(int id, ResiliationDto dto);
  Future<FinancialStats> getFinancialStats(DateTime mois);
}

// Providers :
// abonnementsListProvider (avec filter)
// abonnementDetailProvider(id)
// financialStatsProvider(mois)
// abonnementsEnRetardProvider → liste pour alertes
```

---

## 📄 Génération PDF — Courrier de Résiliation

```dart
// lib/core/pdf/courrier_resiliation_pdf.dart
// Format lettre officielle avec :
// - En-tête Canal+ Manager (logo + coordonnées agence)
// - Objet : "Résiliation abonnement Canal+ — Référence XXXX"
// - Corps : formule de politesse + détails résiliation + date d'effet
// - Signature agent
// - Cachet agence si disponible
```

---

## ✅ Critères de Validation Module Abonnements

- [ ] Alerte J-7 visible dans l'interface 7 jours avant échéance
- [ ] Suspension automatique déclenchée à J+15 (testable en changeant la date système)
- [ ] Génération courrier résiliation en 1 clic
- [ ] MRR calculé correctement (somme montants abonnements actifs)
- [ ] Changement formule ne prend effet qu'au prochain cycle
- [ ] Historique des paiements complet et chronologique
- [ ] Notifications locales fonctionnelles sur Android
